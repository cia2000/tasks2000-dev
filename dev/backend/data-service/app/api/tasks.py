from typing import Literal

from fastapi import APIRouter, Depends, Request

from app.models.task import ErrorResponse, TaskClassification, TaskCreate, TaskResponse
from app.repositories.tasks import TaskRepository
from app.services.tasks import TaskService

# === ROUTER === #
router = APIRouter(prefix="/api/v1/tasks", tags=["tasks"], responses={
    # Códigos de error:
    # - Los manejadores que generan estas respuestas se definen en app/main.py
    422: {"model": ErrorResponse, "description": "Petición no válida"},
    503: {"model": ErrorResponse, "description": "Base de datos no disponible"},
})


# === EXCEPCIONES DE API === #
# - Extienden a Exception

# Tarea no encontrada
class TaskNotFound(Exception):
    pass


# Tarea ya completada
class TaskAlreadyCompleted(Exception):
    pass


# === SERVICIO DE TAREAS === #
# Aplica las operaciones de aplicación
def task_service(request: Request) -> TaskService:
    return TaskService(TaskRepository(request.app.state.database))


# === RUTAS === #
# Crear tarea
@router.post("", response_model=TaskResponse, status_code=201)
def create_task(task: TaskCreate, service: TaskService = Depends(task_service)):
    return service.create(task)


# Listar tareas
@router.get("", response_model=list[TaskResponse])
def list_tasks(status: Literal["pending"], service: TaskService = Depends(task_service)):
    return service.pending()


# Obtener tarea
@router.get("/{task_id}", response_model=TaskResponse, responses={404: {"model": ErrorResponse, "description": "Tarea inexistente"}})
def get_task(task_id: str, service: TaskService = Depends(task_service)):
    task = service.get(task_id)
    if task is None:
        raise TaskNotFound()
    return task


# Cambia la clasificación o retorna un código de error
@router.patch(
    "/{task_id}/classification",
    response_model=TaskResponse,
    responses={
        404: {"model": ErrorResponse, "description": "Tarea inexistente"},
        409: {"model": ErrorResponse, "description": "Tarea completada"},
    },
)
def classify_task(task_id: str, classification: TaskClassification, service: TaskService = Depends(task_service)):
    task = service.classify(task_id, classification)
    if task is None:
        if service.get(task_id) is None:
            raise TaskNotFound()
        raise TaskAlreadyCompleted()
    return task


# Completa una tarea pendiente; repetir la operación conserva el mismo estado.
@router.patch(
    "/{task_id}/complete",
    response_model=TaskResponse,
    responses={404: {"model": ErrorResponse, "description": "Tarea inexistente"}},
)
def complete_task(task_id: str, service: TaskService = Depends(task_service)):
    task = service.complete(task_id)
    if task is None:
        raise TaskNotFound()
    return task
