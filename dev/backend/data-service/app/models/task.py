from typing import Literal

from pydantic import BaseModel, ConfigDict, StrictBool, field_validator


class TaskCreate(BaseModel):
    model_config = ConfigDict(extra="forbid")

    title: str
    description: str | None = None

    @field_validator("title")
    @classmethod
    def valid_title(cls, value: str) -> str:
        value = value.strip()
        if not value:
            raise ValueError("El título no puede estar vacío.")
        return value


class TaskResponse(BaseModel):
    id: str
    title: str
    description: str | None
    status: Literal["pending", "completed"]
    important: bool | None
    urgent: bool | None


class TaskClassification(BaseModel):
    model_config = ConfigDict(extra="forbid")
    important: StrictBool | None
    urgent: StrictBool | None


class ErrorDetail(BaseModel):
    field: str
    message: str


class ErrorBody(BaseModel):
    code: str
    message: str
    details: list[ErrorDetail]


class ErrorResponse(BaseModel):
    error: ErrorBody
