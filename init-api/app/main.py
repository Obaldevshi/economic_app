import logging

from fastapi import FastAPI, Request
from fastapi.encoders import jsonable_encoder
from fastapi.responses import JSONResponse
from fastapi.middleware.cors import CORSMiddleware
from fastapi.exceptions import RequestValidationError

from app.config.settings import settings
from app.api.v1.router import api_router
from app.api.health import router as health_router
from app.core.exceptions import BaseError
from app.core.responses import SuccessResponse
from app.core.middleware import RequestLoggingMiddleware, SecurityHeadersMiddleware

logging.basicConfig(
    level=logging.DEBUG if settings.debug else logging.INFO,
    format="%(asctime)s %(levelname)s [%(name)s] %(message)s",
)

app = FastAPI(title=settings.app_name, version=settings.app_version, debug=settings.debug)

app.add_middleware(RequestLoggingMiddleware)
app.add_middleware(
    CORSMiddleware,
    allow_origins=settings.cors_origins_list,
    allow_credentials=True,
    allow_methods=["*"],
    allow_headers=["*"],
)
app.add_middleware(SecurityHeadersMiddleware)


@app.exception_handler(BaseError)
async def base_error_handler(_: Request, exc: BaseError):
    return JSONResponse(status_code=exc.status_code, content={"status_code": exc.status_code, "message": exc.message},
                        headers=exc.headers)


@app.exception_handler(RequestValidationError)
async def validation_error_handler(request: Request, exc: RequestValidationError):
    # Apply to ALL routes, including /user/change-password. Missing-field errors
    # can contain the complete request body, while ctx may carry validator data.
    errors = [{key: value for key, value in error.items() if key in {"loc", "msg", "type"}}
              for error in exc.errors()]
    return JSONResponse(
        status_code=422,
        content={
            "status_code": 422,
            "message": "Validation error",
            "errors": jsonable_encoder(errors),
        },
    )


@app.get("/")
def read_root():
    return SuccessResponse(
        message="Welcome to the API",
        data={
            "name": settings.app_name,
            "version": settings.app_version,
            "description": "Personal impulse-saving and long-term projection API",
        },
    )


app.include_router(health_router)
app.include_router(api_router)
