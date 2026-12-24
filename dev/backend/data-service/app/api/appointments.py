from typing import Literal

from fastapi import APIRouter, Depends, Request

from app.models.appointment import AppointmentCreate, AppointmentResponse
from app.models.task import ErrorResponse, TaskObjectiveResponse, TaskObjectiveUpdate
from app.repositories.appointments import AppointmentRepository
from app.repositories.objectives import ObjectiveRepository
from app.services.appointments import AppointmentService


router = APIRouter(prefix="/api/v1/appointments", tags=["appointments"], responses={
    422: {"model": ErrorResponse, "description": "Petición o hora local no válida"},
    503: {"model": ErrorResponse, "description": "Zona o base de datos no disponible"},
})


class AppointmentNotFound(Exception):
    pass


def appointment_service(request: Request) -> AppointmentService:
    return AppointmentService(
        AppointmentRepository(request.app.state.database),
        ObjectiveRepository(request.app.state.database),
        request.app.state.settings,
    )


@router.post("", response_model=AppointmentResponse, status_code=201, responses={
    404: {"model": ErrorResponse, "description": "Objetivo inexistente"},
    409: {"model": ErrorResponse, "description": "La zona configurada ha cambiado"},
})
def create_appointment(appointment: AppointmentCreate, service: AppointmentService = Depends(appointment_service)):
    return service.create(appointment)


@router.get("", response_model=list[AppointmentResponse])
def list_appointments(status: Literal["pending"], service: AppointmentService = Depends(appointment_service)):
    return service.pending()


@router.get("/{appointment_id}", response_model=AppointmentResponse, responses={
    404: {"model": ErrorResponse, "description": "Cita u objetivo inexistente"},
})
def get_appointment(appointment_id: str, service: AppointmentService = Depends(appointment_service)):
    appointment = service.get(appointment_id)
    if appointment is None:
        raise AppointmentNotFound()
    return appointment


@router.get("/{appointment_id}/objective", response_model=TaskObjectiveResponse, responses={
    404: {"model": ErrorResponse, "description": "Cita u objetivo inexistente"},
})
def get_appointment_objective(appointment_id: str, service: AppointmentService = Depends(appointment_service)):
    association = service.get_objective(appointment_id)
    if association is None:
        raise AppointmentNotFound()
    return association


@router.put("/{appointment_id}/objective", response_model=TaskObjectiveResponse, responses={
    404: {"model": ErrorResponse, "description": "Cita u objetivo inexistente"},
})
def put_appointment_objective(
    appointment_id: str, association: TaskObjectiveUpdate,
    service: AppointmentService = Depends(appointment_service),
):
    result = service.set_objective(appointment_id, association.objectiveId)
    if result is None:
        raise AppointmentNotFound()
    return result
