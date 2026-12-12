from pydantic import BaseModel, EmailStr, Field
from app.schemas.password import CurrentPassword


class Token(BaseModel):
    access_token: str
    token_type: str
    expires_in: int


class LoginRequest(BaseModel):
    email: EmailStr = Field(max_length=254)
    password: CurrentPassword
