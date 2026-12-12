import hashlib
import hmac
import threading
import time
from datetime import datetime, timezone

from sqlalchemy.exc import IntegrityError
from sqlalchemy.orm import Session
from app.core.exceptions import BaseError, UnauthorizedError, ConflictError, ValidationError
from app.repositories.password_reset_repository import PasswordResetRepository
from app.repositories.user_repository import UserRepository
from app.schemas.auth import LoginRequest, Token as TokenData
from app.models.user import User
from app.core.security import create_access_token, verify_password, get_password_hash
from app.schemas.user import UserCreate
from app.config.settings import settings
from app.utils.validation import is_password_length_valid
from app.constants.messages import AuthMessages
from app.constants.messages import ValidationMessages

# Valid non-account hash: unknown addresses still perform a bcrypt check.
_DUMMY_HASH = "$2b$12$nvrxfwCr2084E8J8UOu7RetgL4kvINgkeh5axmSBqCBbr5E4.QES6"
INVALID_CREDENTIALS = "Invalid email or password"
_limit_cleanup_lock = threading.Lock()
_next_limit_cleanup = 0.0


class AuthService:
    def __init__(self, db: Session):
        self.repository = UserRepository(db)

    def check_attempts(self, client_ip: str, action: str, email: str = ""):
        global _next_limit_cleanup
        # Reuse the existing, database-locked security counters, not a per-worker
        # dictionary. Distinct HMAC namespaces never interfere with recovery.
        limits = PasswordResetRepository(self.repository.db)
        now = datetime.now(timezone.utc).replace(tzinfo=None)

        def key(value):
            return hmac.new(settings.secret_key.encode(), value.encode(), hashlib.sha256).hexdigest()

        cleanup = time.monotonic() >= _next_limit_cleanup and _limit_cleanup_lock.acquire(blocking=False)
        try:
            allowed = limits.allow(key(f"auth:{action}:ip:{client_ip}"), now, 60,
                                   30 if action == "login" else 5)
            if allowed and email:
                allowed = limits.allow(key(f"auth:{action}:identity:{email.strip().lower()}"),
                                       now, 60, 10)
            if cleanup:
                limits.prune_expired_limits(now)
            limits.db.commit()  # Count rejected attempts too; release the locks.
            if cleanup:
                _next_limit_cleanup = time.monotonic() + 300
        except Exception:
            limits.db.rollback()
            raise
        finally:
            if cleanup:
                _limit_cleanup_lock.release()
        if not allowed:
            error = BaseError("Too many authentication attempts", 429)
            error.headers = {"Retry-After": "60"}
            raise error

    def create_user(self, user_data: UserCreate) -> User:
        if self.repository.email_exists(user_data.email):
            raise ConflictError(AuthMessages.ALREADY_EXISTS.value)

        if not is_password_length_valid(user_data.password):
            raise ValidationError(ValidationMessages.PASSWORD_TOO_SHORT.value)

        hashed_password = get_password_hash(user_data.password)

        user_dict = user_data.model_dump(exclude={'password'})
        user_dict['hashed_password'] = hashed_password

        try:
            return self.repository.create(user_dict)
        except IntegrityError:
            raise ConflictError(AuthMessages.ALREADY_EXISTS.value)

    def authenticate_user(self, login_data: LoginRequest) -> TokenData:
        user = self.repository.get_by_email(login_data.email)

        valid = verify_password(login_data.password, user.hashed_password if user else _DUMMY_HASH)
        if user is None or not valid:
            raise UnauthorizedError(INVALID_CREDENTIALS)

        access_token = create_access_token(
            user_id=user.id,
            email=user.email,
            session_version=user.session_version,
        )

        return TokenData(
            access_token=access_token,
            token_type="bearer",
            expires_in=settings.access_token_expire_minutes * 60
        )
