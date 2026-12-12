"""Security regressions; no SMTP, external services or database connections."""
import inspect
import base64
import hashlib
import hmac
import json
from datetime import date, datetime, timedelta, timezone
import unittest
from types import SimpleNamespace
from unittest.mock import MagicMock, patch

from fastapi.testclient import TestClient
from pydantic import ValidationError

from app.api.v1 import auth, categories, savings, user
from app.config.database import get_db
from app.core.exceptions import BaseError, UnauthorizedError
from app.core.security import get_current_user, verify_password
from app.core import security
from app.main import app
from app.schemas.auth import LoginRequest
from app.schemas.password_reset import PasswordResetConfirm
from app.schemas.user import PasswordChange, UserCreate, UserUpdate
from app.services.auth_service import AuthService, INVALID_CREDENTIALS, _DUMMY_HASH
from app.services import exchange_rate_service as fx


class SecurityHardeningTests(unittest.TestCase):
    def test_https_security_headers_cover_preflight_and_auth_errors(self):
        with TestClient(app, base_url="https://testserver") as client:
            preflight = client.options("/api/v1/auth/login", headers={
                "Origin": "https://sberiga.ru",
                "Access-Control-Request-Method": "POST",
            })
            unauthorized = client.get("/api/v1/users/")
            self.assertEqual(unauthorized.status_code, 401)
            for response in (preflight, unauthorized):
                self.assertEqual(response.headers["Strict-Transport-Security"], "max-age=2592000")
                self.assertIn("frame-ancestors 'none'", response.headers["Content-Security-Policy"])
                self.assertEqual(response.headers["Cache-Control"], "no-store")
                self.assertIn("camera=()", response.headers["Permissions-Policy"])
                self.assertEqual(response.headers["Referrer-Policy"], "no-referrer")

    def test_jwt_legacy_format_and_algorithm_and_expiry_guards(self):
        # Old JOSE-issued HMAC tokens remain valid; no production token is read.
        config = SimpleNamespace(secret_key="isolated-key-at-least-thirty-two-bytes", algorithm="HS256",
                                 access_token_expire_minutes=30)
        payload = {"user_id": 42, "email": "test@example.com", "session_version": 0,
                   "exp": int((datetime.now(timezone.utc) + timedelta(minutes=5)).timestamp())}

        def part(data):
            return base64.urlsafe_b64encode(json.dumps(data, separators=(",", ":")).encode()).rstrip(b"=")

        def legacy_token(data, algorithm="HS256"):
            wire = part({"alg": algorithm, "typ": "JWT"}) + b"." + part(data)
            digest = hashlib.sha256 if algorithm == "HS256" else hashlib.sha512
            signature = base64.urlsafe_b64encode(hmac.new(config.secret_key.encode(), wire, digest).digest()).rstrip(b"=")
            return (wire + b"." + signature).decode()

        with patch.object(security, "settings", config):
            old = legacy_token(payload)
            self.assertEqual(security.verify_token(old)["user_id"], 42)
            current = security.create_access_token(42, "test@example.com", session_version=3)
            header, claims, signature = current.split(".")
            expected = hmac.new(config.secret_key.encode(), f"{header}.{claims}".encode(), hashlib.sha256).digest()
            self.assertEqual(base64.urlsafe_b64decode(signature + "=" * (-len(signature) % 4)), expected)
            self.assertEqual(json.loads(base64.urlsafe_b64decode(claims + "=" * (-len(claims) % 4)))["session_version"], 3)
            altered = legacy_token(payload, "HS512")
            self.assertIsNone(security.verify_token(altered))
            payload["exp"] = int((datetime.now(timezone.utc) - timedelta(seconds=1)).timestamp())
            self.assertIsNone(security.verify_token(legacy_token(payload)))
            del payload["exp"]
            self.assertIsNone(security.verify_token(legacy_token(payload)))

    def test_password_byte_limit_for_all_credential_inputs(self):
        constructors = [
            lambda value: LoginRequest(email="test@example.com", password=value),
            lambda value: UserCreate(email="test@example.com", first_name="Test", password=value),
            lambda value: PasswordChange(current_password="test-value", new_password=value),
            lambda value: PasswordChange(current_password=value, new_password="test-value"),
            lambda value: PasswordResetConfirm(email="test@example.com", code="123456", new_password=value),
        ]
        for create in constructors:
            create("я" * 36)
            for value in ("я" * 37, "a" * 73):
                with self.assertRaises(ValidationError):
                    create(value)

    def test_corrupt_hash_and_oversized_password_fail_closed(self):
        self.assertFalse(verify_password("test-value", "invalid-test-hash"))
        self.assertFalse(verify_password("я" * 37, _DUMMY_HASH))

    def test_unknown_and_wrong_password_use_same_error_and_bcrypt(self):
        service = AuthService(MagicMock())
        credentials = LoginRequest(email="test@example.com", password="test-value")
        for account in (None, SimpleNamespace(hashed_password="test-hash")):
            service.repository = MagicMock()
            service.repository.get_by_email.return_value = account
            with patch("app.services.auth_service.verify_password", return_value=False) as verify:
                with self.assertRaises(UnauthorizedError) as error:
                    service.authenticate_user(credentials)
                self.assertEqual(error.exception.status_code, 401)
                self.assertEqual(error.exception.message, INVALID_CREDENTIALS)
                verify.assert_called_once_with(credentials.password, account.hashed_password if account else _DUMMY_HASH)

    def test_throttle_persists_denial_without_storing_identity(self):
        service = AuthService(MagicMock())
        with patch("app.services.auth_service.PasswordResetRepository") as factory:
            repo = factory.return_value
            repo.allow.return_value = False
            with self.assertRaises(BaseError) as error:
                service.check_attempts("test-ip", "login", "test@example.com")
            self.assertEqual(error.exception.status_code, 429)
            self.assertEqual(error.exception.headers["Retry-After"], "60")
            repo.db.commit.assert_called_once()
            key = repo.allow.call_args.args[0]
            self.assertRegex(key, r"^[0-9a-f]{64}$")
            self.assertNotIn("test-ip", key)

    def test_throttle_database_failure_rolls_back(self):
        with patch("app.services.auth_service.PasswordResetRepository") as factory:
            repo = factory.return_value
            repo.allow.side_effect = RuntimeError("isolated storage failure")
            with self.assertRaises(RuntimeError):
                AuthService(MagicMock()).check_attempts("test-ip", "login")
            repo.db.rollback.assert_called_once()

    def test_expired_security_metadata_is_pruned_in_bounded_batches(self):
        with patch("app.services.auth_service.PasswordResetRepository") as factory, \
                patch("app.services.auth_service._next_limit_cleanup", 0):
            repo = factory.return_value
            repo.allow.return_value = True
            AuthService(MagicMock()).check_attempts("test-ip", "login", "test@example.com")
            repo.prune_expired_limits.assert_called_once()
            repo.db.commit.assert_called_once()

    def test_profile_update_does_not_accept_explicit_nulls(self):
        UserUpdate()
        for field in ("first_name", "last_name", "email"):
            with self.assertRaises(ValidationError):
                UserUpdate(**{field: None})

    def test_validation_never_echoes_credentials_on_profile_route(self):
        previous = dict(app.dependency_overrides)
        app.dependency_overrides[get_db] = lambda: MagicMock()
        app.dependency_overrides[get_current_user] = lambda: {"user_id": 42}
        try:
            with TestClient(app) as client:
                response = client.post("/api/v1/users/change-password", json={"current_password": "synthetic-private-input"})
                self.assertEqual(response.status_code, 422)
                self.assertNotIn("synthetic-private-input", response.text)
                self.assertNotIn('"input"', response.text)
                self.assertNotIn('"ctx"', response.text)
                self.assertEqual(response.headers["Cache-Control"], "no-store")
                self.assertEqual(response.headers["X-Content-Type-Options"], "nosniff")
                self.assertEqual(response.headers["X-Frame-Options"], "DENY")
        finally:
            app.dependency_overrides.clear()
            app.dependency_overrides.update(previous)

    def test_sync_database_routes_do_not_block_event_loop(self):
        for route in (auth.login, auth.register, user.get_user, user.change_password,
                      categories.get_categories, savings.get_events, savings.create_event):
            self.assertFalse(inspect.iscoroutinefunction(route), route.__name__)


class ExchangeRateStartupTests(unittest.IsolatedAsyncioTestCase):
    async def test_fresh_persisted_rates_do_not_wait_for_external_http(self):
        repo = MagicMock()
        repo.get_last.return_value = SimpleNamespace(
            as_of=date.today(), fetched_at=datetime.now(timezone.utc),
            rub_per_unit={"RUB": "1", "USD": "90"},
        )
        with patch.object(fx, "ExchangeRateRepository", return_value=repo), \
                patch.object(fx.httpx, "AsyncClient") as network:
            db = MagicMock()
            result = await fx.ExchangeRateService().get_rates(db)
            self.assertEqual(result["rub_per_unit"]["RUB"], 1)
            self.assertFalse(result["is_stale"])
            network.assert_not_called()
            db.commit.assert_called_once()
