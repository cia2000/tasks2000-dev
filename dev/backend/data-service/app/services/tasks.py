from app.models.task import TaskClassification, TaskCreate
from app.repositories.tasks import TaskRepository


class TaskService:
    def __init__(self, repository: TaskRepository):
        self.repository = repository

    def create(self, task: TaskCreate):
        return self.repository.create({
            "title": task.title,
            "description": task.description,
            "status": "pending",
            "important": None,
            "urgent": None,
        })

    def pending(self):
        return self.repository.pending()

    def get(self, task_id: str):
        return self.repository.get(task_id)

    def classify(self, task_id: str, classification: TaskClassification):
        return self.repository.classify_pending(task_id, classification.important, classification.urgent)

    def complete(self, task_id: str):
        return self.repository.complete(task_id)
