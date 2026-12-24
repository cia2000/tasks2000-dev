from bson import ObjectId

from app.exceptions import ObjectiveNotFound
from app.models.task import TaskClassification, TaskCreate
from app.repositories.objectives import ObjectiveRepository
from app.repositories.tasks import TaskRepository


# === TASK SERVICE === #
# Este es el [servicio que se instancia y utiliza en la
# operaciones con tareas] (api/tasks.py)
# - repository:
#   - Abstracción de la base de datos en la que se persisten
#   las tareas
#   - El servicio realiza operaciones con la BD a través de
#   la instancia de TaskRepository (repositories/tasks.py)

class TaskService:
    def __init__(self, repository: TaskRepository, objectives: ObjectiveRepository):
        self.repository = repository
        self.objectives = objectives

    # [Crear nueva tarea]
    def create(self, task: TaskCreate):
        document = {
            "type": "ANYTIME",
            "title": task.title,
            "description": task.description,
            "status": "pending",
            "important": None,
            "urgent": None,
        }
        if task.objectiveId is not None:
            objective = self.objectives.get(task.objectiveId)
            if objective is None:
                raise ObjectiveNotFound()
            document["objectiveId"] = ObjectId(objective["id"])
        return self.repository.create(document)

    # [Recuperar lista de tareas pendientes]
    def pending(self):
        return self.repository.pending()

    # [Recuperar una tarea]
    def get(self, task_id: str):
        return self.repository.get(task_id)

    # [Cambiar clasificación de una tarea]
    def classify(self, task_id: str, classification: TaskClassification):
        return self.repository.classify_pending(task_id, classification.important, classification.urgent)

    # [Completar una tarea]
    def complete(self, task_id: str):
        return self.repository.complete(task_id)

    def get_objective(self, task_id: str):
        task = self.repository.get(task_id)
        if task is None:
            return None
        objective_id = task.get("objectiveId")
        if objective_id is None:
            return {"objective": None}
        objective = self.objectives.get(str(objective_id))
        if objective is None:
            raise ObjectiveNotFound()
        return {"objective": objective}

    def set_objective(self, task_id: str, objective_id: str | None):
        if self.repository.get(task_id) is None:
            return None
        objective = None
        if objective_id is not None:
            objective = self.objectives.get(objective_id)
            if objective is None:
                raise ObjectiveNotFound()
        updated = self.repository.set_objective(
            task_id, ObjectId(objective["id"]) if objective is not None else None,
        )
        if updated is None:
            return None
        return {"objective": objective}
