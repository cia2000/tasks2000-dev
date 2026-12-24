from app.models.objective import ObjectiveCreate, ObjectiveUpdate
from app.repositories.objectives import ObjectiveRepository


class ObjectiveService:
    def __init__(self, repository: ObjectiveRepository):
        self.repository = repository

    def create(self, objective: ObjectiveCreate):
        return self.repository.create(objective.model_dump())

    def list(self):
        return self.repository.list()

    def get(self, objective_id: str):
        return self.repository.get(objective_id)

    def update(self, objective_id: str, objective: ObjectiveUpdate):
        return self.repository.update(objective_id, objective.model_dump(exclude_unset=True))
