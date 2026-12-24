from typing import Literal

from pydantic import BaseModel, ConfigDict, field_validator

from app.models.objective import ObjectiveResponse


class AppointmentCreate(BaseModel):
    model_config = ConfigDict(extra="forbid")

    title: str
    description: str | None = None
    localStart: str
    expectedTimeZone: str
    objectiveId: str | None = None

    @field_validator("title")
    @classmethod
    def valid_title(cls, value: str) -> str:
        value = value.strip()
        if not value:
            raise ValueError("El título no puede estar vacío.")
        return value


class AppointmentResponse(BaseModel):
    id: str
    type: Literal["FIXED"]
    title: str
    description: str | None
    status: Literal["pending"]
    startInstant: str
    startTimeZone: str
    objective: ObjectiveResponse | None
