from fastapi import APIRouter, Request
from pydantic import BaseModel

from app.models.task import ErrorResponse
from app.services.appointment_time import configured_zone


router = APIRouter(prefix="/api/v1", tags=["configuration"])


class ConfigurationResponse(BaseModel):
    appointmentTimeZone: str


@router.get(
    "/configuration",
    response_model=ConfigurationResponse,
    responses={503: {"model": ErrorResponse, "description": "Zona horaria no disponible"}},
)
def get_configuration(request: Request):
    zone = configured_zone(request.app.state.settings.appointment_time_zone)
    return ConfigurationResponse(appointmentTimeZone=zone.name)
