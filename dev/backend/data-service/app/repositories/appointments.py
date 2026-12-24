from bson import ObjectId
from bson.errors import InvalidId
from pymongo import ReturnDocument


class AppointmentRepository:
    def __init__(self, database):
        self.collection = database["tasks"]

    @staticmethod
    def _to_appointment(document):
        return {**{k: v for k, v in document.items() if k != "_id"}, "id": str(document["_id"])}

    def create(self, data):
        document = dict(data)
        document["_id"] = self.collection.insert_one(document).inserted_id
        return self._to_appointment(document)

    def pending(self):
        documents = self.collection.find({"type": "FIXED", "status": "pending"}).sort("startInstant", 1)
        return [self._to_appointment(document) for document in documents]

    def get(self, appointment_id):
        try:
            object_id = ObjectId(appointment_id)
        except (InvalidId, TypeError):
            return None
        document = self.collection.find_one({"_id": object_id, "type": "FIXED"})
        return self._to_appointment(document) if document else None

    def set_objective(self, appointment_id, objective_id):
        try:
            object_id = ObjectId(appointment_id)
        except (InvalidId, TypeError):
            return None
        document = self.collection.find_one_and_update(
            {"_id": object_id, "type": "FIXED"},
            {"$set": {"objectiveId": objective_id}},
            return_document=ReturnDocument.AFTER,
        )
        return self._to_appointment(document) if document else None
