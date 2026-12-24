from bson import ObjectId
from bson.errors import InvalidId
from pymongo import ReturnDocument


# === TASK REPOSITORY === #
# [Abstracción de la base de datos] usada para persistir tareas.
# - Implementa operaciones que se ejecutan sobre la base de
# datos configurada

class TaskRepository:
    def __init__(self, database):
        self.collection = database["tasks"]

    # [De objeto JSON a instancia de Task]
    @staticmethod
    def _to_task(document):
        return {**{k: v for k, v in document.items() if k != "_id"}, "id": str(document["_id"])}

    # [Crear tarea]
    def create(self, data):
        document = dict(data)
        document["_id"] = self.collection.insert_one(document).inserted_id
        return self._to_task(document)

    # [Recuperar tareas pendientes]
    def pending(self):
        return [self._to_task(document) for document in self.collection.find({"type": "ANYTIME", "status": "pending"})]

    # [Recuperar tarea]
    def get(self, task_id):
        try:
            object_id = ObjectId(task_id)
        except (InvalidId, TypeError):
            return None
        document = self.collection.find_one({"_id": object_id, "type": "ANYTIME"})
        return self._to_task(document) if document else None

    # [Clasificar tarea]
    def classify_pending(self, task_id, important, urgent):
        try:
            object_id = ObjectId(task_id)
        except (InvalidId, TypeError):
            return None
        document = self.collection.find_one_and_update(
            {"_id": object_id, "type": "ANYTIME", "status": "pending"},
            {"$set": {"important": important, "urgent": urgent}},
            return_document=ReturnDocument.AFTER,
        )
        return self._to_task(document) if document else None

    # [Marcar como completada] una tarea
    def complete(self, task_id):
        try:
            object_id = ObjectId(task_id)
        except (InvalidId, TypeError):
            return None
        document = self.collection.find_one_and_update(
            {"_id": object_id, "type": "ANYTIME", "status": {"$in": ["pending", "completed"]}},
            {"$set": {"status": "completed"}},
            return_document=ReturnDocument.AFTER,
        )
        return self._to_task(document) if document else None

    def set_objective(self, task_id, objective_id):
        try:
            object_id = ObjectId(task_id)
        except (InvalidId, TypeError):
            return None
        document = self.collection.find_one_and_update(
            {"_id": object_id, "type": "ANYTIME"},
            {"$set": {"objectiveId": objective_id}},
            return_document=ReturnDocument.AFTER,
        )
        return self._to_task(document) if document else None
