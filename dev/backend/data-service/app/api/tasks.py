from typing import Literal

from fastapi import APIRouter, Depends, Request

from app.models.task import ErrorResponse, TaskClassification, TaskCreate, TaskResponse, TaskObjectiveResponse, TaskObjectiveUpdate
from app.repositories.objectives import ObjectiveRepository
from app.repositories.tasks import TaskRepository
from app.services.tasks import TaskService


# === ROUTER (TAREAS) === #
# [Crea el router] para tareas
# - Añade el prefijo `/api/v1/tasks` a todas las rutas del router.
# - Agrupa las operaciones en la categoría `tasks` de la documentación.
router = APIRouter(prefix="/api/v1/tasks", tags=["tasks"], responses={
    # [Respuestas de error comunes documentadas en OpenAPI]
    # - Los manejadores que generan las respuestas se definen en app/main.py.
    422: {"model": ErrorResponse, "description": "Petición no válida"},
    503: {"model": ErrorResponse, "description": "Base de datos no disponible"},
})


# === EXCEPCIONES DE API === #
# - Los manejadores de app/main.py convierten estas excepciones
#   en respuestas HTTP con el formato ErrorResponse.

# [Tarea no encontrada] -> respuesta 404.
class TaskNotFound(Exception):
    pass


# [Tarea ya completada] -> respuesta 409 al intentar clasificarla.
class TaskAlreadyCompleted(Exception):
    pass


# === SERVICIO DE TAREAS === #
# [Prepara el servicio] que utilizarán las rutas.
# - Obtiene del estado de la aplicación la referencia a la base de datos.
# - Crea el repositorio y lo proporciona a TaskService.
# - FastAPI llama a esta función mediante Depends para resolver la dependencia.
def task_service(request: Request) -> TaskService:
    return TaskService(TaskRepository(request.app.state.database), ObjectiveRepository(request.app.state.database))


# === RUTAS === #
# Rutas que se añaden al router y atienden las peticiones HTTP.

# Depends:
# - Declara una dependencia que FastAPI resuelve antes de llamar a la ruta.
# - Depends(task_service) proporciona a la ruta una instancia de TaskService.

# response_model: (models/task.py)
# - Define cómo FastAPI valida, filtra y documenta los datos de respuesta.

# status_code:
# - Establece el código HTTP de la respuesta exitosa cuando se especifica.

# responses:
# - Documenta respuestas adicionales; no genera por sí mismo los errores.


# [Crear tarea] POST /api/v1/tasks -> TaskResponse
# - FastAPI valida el cuerpo de la petición con TaskCreate (models/task.py).
# - El servicio crea la tarea pendiente y sin clasificar.
# - Una creación correcta devuelve el código 201.
@router.post("", response_model=TaskResponse, status_code=201, responses={
    404: {"model": ErrorResponse, "description": "Objetivo inexistente"},
})
def create_task(task: TaskCreate, service: TaskService = Depends(task_service)):
    return service.create(task)


# [Listar tareas] GET /api/v1/tasks?status=pending -> lista de TaskResponse
# - El parámetro status es obligatorio y solo acepta `pending`.
# - Si no hay tareas pendientes, devuelve una lista vacía.
@router.get("", response_model=list[TaskResponse])
def list_tasks(status: Literal["pending"], service: TaskService = Depends(task_service)):
    return service.pending()


# [Obtener tarea] GET /api/v1/tasks/{task_id} -> TaskResponse
# - Busca por identificador, tanto tareas pendientes como completadas.
# - Si no existe, lanza TaskNotFound.
@router.get(
    "/{task_id}",
    response_model=TaskResponse,
    responses={
        # Documenta la respuesta para una tarea inexistente.
        404: {"model": ErrorResponse, "description": "Tarea inexistente"}
    }
)
def get_task(task_id: str, service: TaskService = Depends(task_service)):
    task = service.get(task_id)
    if task is None:
        raise TaskNotFound()
    return task


# [Cambiar la clasificación] PATCH /api/v1/tasks/{task_id}/classification
# - TaskClassification valida los valores de importancia y urgencia.
# - Solo se actualizan tareas pendientes.
# - Si no se actualiza, distingue entre tarea inexistente y completada.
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


# [Completar tarea] PATCH /api/v1/tasks/{task_id}/complete
# - Devuelve la tarea con estado `completed`.
# - Repetir la operación sobre una tarea completada conserva su estado.
# - Si la tarea no existe, lanza TaskNotFound.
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


@router.get("/{task_id}/objective", response_model=TaskObjectiveResponse, responses={
    404: {"model": ErrorResponse, "description": "Tarea u objetivo inexistente"},
})
def get_task_objective(task_id: str, service: TaskService = Depends(task_service)):
    association = service.get_objective(task_id)
    if association is None:
        raise TaskNotFound()
    return association


@router.put("/{task_id}/objective", response_model=TaskObjectiveResponse, responses={
    404: {"model": ErrorResponse, "description": "Tarea u objetivo inexistente"},
})
def put_task_objective(
    task_id: str, association: TaskObjectiveUpdate, service: TaskService = Depends(task_service),
):
    result = service.set_objective(task_id, association.objectiveId)
    if result is None:
        raise TaskNotFound()
    return result
