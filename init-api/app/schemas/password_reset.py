from typing import Literal

from pydantic import BaseModel, EmailStr, Field
from app.schemas.password import Password


class PasswordResetRequest(BaseModel):
    email: EmailStr = Field(max_length=254)
    language: Literal["ru", "en", "es", "pt", "fr", "de", "zh", "hi", "ar"] = "en"


class PasswordResetConfirm(BaseModel):
    email: EmailStr = Field(max_length=254)
    code: str = Field(pattern=r"^[0-9]{6}$")
    new_password: Password
