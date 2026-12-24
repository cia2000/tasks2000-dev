from fastapi import APIRouter, Depends, Request

from app.exceptions import ObjectiveNotFound
from app.models.objective import ObjectiveCreate, ObjectiveResponse, ObjectiveUpdate
from app.models.task import ErrorResponse
from app.repositories.objectives import ObjectiveRepository
from app.services.objectives import ObjectiveService


router = APIRouter(prefix="/api/v1/objectives", tags=["objectives"], responses={
    422: {"model": ErrorResponse, "description": "Petición no válida"},
    503: {"model": ErrorResponse, "description": "Base de datos no disponible"},
})


def objective_service(request: Request) -> ObjectiveService:
    return ObjectiveService(ObjectiveRepository(request.app.state.database))


@router.post("", response_model=ObjectiveResponse, status_code=201)
def create_objective(objective: ObjectiveCreate, service: ObjectiveService = Depends(objective_service)):
    return service.create(objective)


@router.get("", response_model=list[ObjectiveResponse])
def list_objectives(service: ObjectiveService = Depends(objective_service)):
    return service.list()


@router.get("/{objective_id}", response_model=ObjectiveResponse, responses={
    404: {"model": ErrorResponse, "description": "Objetivo inexistente"},
})
def get_objective(objective_id: str, service: ObjectiveService = Depends(objective_service)):
    objective = service.get(objective_id)
    if objective is None:
        raise ObjectiveNotFound()
    return objective


@router.patch("/{objective_id}", response_model=ObjectiveResponse, responses={
    404: {"model": ErrorResponse, "description": "Objetivo inexistente"},
})
def update_objective(
    objective_id: str, objective: ObjectiveUpdate, service: ObjectiveService = Depends(objective_service),
):
    updated = service.update(objective_id, objective)
    if updated is None:
        raise ObjectiveNotFound()
    return updated
