from typing import Literal

from pydantic import BaseModel, ConfigDict, Field, field_validator, model_validator


Priority = Literal["HIGH", "MEDIUM", "LOW"]


def valid_name(value: str) -> str:
    value = value.strip()
    if not value:
        raise ValueError("El nombre no puede estar vacío.")
    return value


class ObjectiveCreate(BaseModel):
    model_config = ConfigDict(extra="forbid")

    name: str
    priority: Priority

    _valid_name = field_validator("name")(valid_name)


class ObjectiveUpdate(BaseModel):
    model_config = ConfigDict(extra="forbid", json_schema_extra={"minProperties": 1})

    # La ausencia permite PATCH parcial; un null explícito no es válido.
    name: str = Field(default_factory=lambda: None)
    priority: Priority = Field(default_factory=lambda: None)

    @model_validator(mode="before")
    @classmethod
    def require_change(cls, data):
        if isinstance(data, dict) and not data:
            raise ValueError("Debe indicarse al menos un campo.")
        return data

    _valid_name = field_validator("name")(valid_name)


class ObjectiveResponse(BaseModel):
    id: str
    name: str
    priority: Priority
