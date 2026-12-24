from typing import Literal

from pydantic import BaseModel, ConfigDict, StrictBool, field_validator

from app.models.objective import ObjectiveResponse

# === TASKS MODEL === #
# Modelos Pydantic utilizados para validar los datos de las
# solicitudes y definir las respuestas de la API (api/tasks.py).


# [Datos para crear una tarea]
# - El título es obligatorio; la descripción puede omitirse.
# - No se admiten campos adicionales en la solicitud.
class TaskCreate(BaseModel):
    model_config = ConfigDict(extra="forbid")

    title: str
    description: str | None = None
    objectiveId: str | None = None

    # [Validar título]
    # - Elimina los espacios iniciales y finales.
    # - Rechaza el título si está vacío o solo contiene espacios.
    @field_validator("title")
    @classmethod
    def valid_title(cls, value: str) -> str:
        value = value.strip()
        if not value:
            raise ValueError("El título no puede estar vacío.")
        return value


# [Respuesta con los datos de una tarea]
# - status: estado pendiente o completado.
# - important y urgent: true, false o null cuando no se han indicado.
# - La tarea solo se considera clasificada si ambos valores están indicados.
class TaskResponse(BaseModel):
    id: str
    title: str
    description: str | None
    status: Literal["pending", "completed"]
    important: bool | None
    urgent: bool | None


# [Datos para cambiar la clasificación]
# - Ambos campos son obligatorios y no se admiten campos adicionales.
# - StrictBool evita convertir otros valores, como cadenas, en booleanos.
# - Cada campo acepta también null para dejar el valor sin indicar.
class TaskClassification(BaseModel):
    model_config = ConfigDict(extra="forbid")
    important: StrictBool | None
    urgent: StrictBool | None


class TaskObjectiveUpdate(BaseModel):
    model_config = ConfigDict(extra="forbid")

    objectiveId: str | None


class TaskObjectiveResponse(BaseModel):
    objective: ObjectiveResponse | None


# === MODELOS DE ERROR === #
# Definen la estructura de las respuestas de error de la API.

# [Detalle de un error]
# - Identifica el campo afectado y describe el problema.
class ErrorDetail(BaseModel):
    field: str
    message: str


# [Contenido del error]
# - code: código estable que identifica el error.
# - message: descripción legible.
# - details: lista de detalles; puede estar vacía.
class ErrorBody(BaseModel):
    code: str
    message: str
    details: list[ErrorDetail]


# [Respuesta de error] -> objeto que contiene ErrorBody.
class ErrorResponse(BaseModel):
    error: ErrorBody
