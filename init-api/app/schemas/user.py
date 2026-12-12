from typing import Optional
from pydantic import BaseModel, EmailStr, Field, model_validator
from app.schemas.password import Password, CurrentPassword
from datetime import datetime


class UserBase(BaseModel):
    email: EmailStr
    first_name: str
    last_name: str = ""


class UserCreate(UserBase):
    email: EmailStr = Field(max_length=254)
    first_name: str = Field(min_length=1, max_length=100)
    last_name: str = Field(default="", max_length=100)
    password: Password


class UserUpdate(BaseModel):
    first_name: Optional[str] = Field(default=None, min_length=1, max_length=100)
    last_name: Optional[str] = Field(default=None, max_length=100)
    email: Optional[EmailStr] = Field(default=None, max_length=254)

    @model_validator(mode="before")
    @classmethod
    def reject_explicit_nulls(cls, data):
        if isinstance(data, dict) and any(
            key in data and data[key] is None
            for key in ("first_name", "last_name", "email")
        ):
            raise ValueError("Profile fields cannot be null")
        return data


class PasswordChange(BaseModel):
    current_password: CurrentPassword
    new_password: Password


class UserResponse(UserBase):
    id: int
    created_at: datetime
    updated_at: datetime

    model_config = {
        "from_attributes": True
    }
