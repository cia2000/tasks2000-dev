from app.models.task import TaskClassification, TaskCreate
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
    def __init__(self, repository: TaskRepository):
        self.repository = repository

    # [Crear nueva tarea]
    def create(self, task: TaskCreate):
        return self.repository.create({
            "title": task.title,
            "description": task.description,
            "status": "pending",
            "important": None,
            "urgent": None,
        })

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
