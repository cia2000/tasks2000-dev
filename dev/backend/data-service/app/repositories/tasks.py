from bson import ObjectId
from bson.errors import InvalidId
from pymongo import ReturnDocument


class TaskRepository:
    def __init__(self, database):
        self.collection = database["tasks"]

    @staticmethod
    def _to_task(document):
        return {**{k: v for k, v in document.items() if k != "_id"}, "id": str(document["_id"])}

    def create(self, data):
        document = dict(data)
        document["_id"] = self.collection.insert_one(document).inserted_id
        return self._to_task(document)

    def pending(self):
        return [self._to_task(document) for document in self.collection.find({"status": "pending"})]

    def get(self, task_id):
        try:
            object_id = ObjectId(task_id)
        except (InvalidId, TypeError):
            return None
        document = self.collection.find_one({"_id": object_id})
        return self._to_task(document) if document else None

    def classify_pending(self, task_id, important, urgent):
        try:
            object_id = ObjectId(task_id)
        except (InvalidId, TypeError):
            return None
        document = self.collection.find_one_and_update(
            {"_id": object_id, "status": "pending"},
            {"$set": {"important": important, "urgent": urgent}},
            return_document=ReturnDocument.AFTER,
        )
        return self._to_task(document) if document else None

    def complete(self, task_id):
        try:
            object_id = ObjectId(task_id)
        except (InvalidId, TypeError):
            return None
        document = self.collection.find_one_and_update(
            {"_id": object_id, "status": {"$in": ["pending", "completed"]}},
            {"$set": {"status": "completed"}},
            return_document=ReturnDocument.AFTER,
        )
        return self._to_task(document) if document else None
