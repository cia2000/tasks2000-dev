from bson import ObjectId
from bson.errors import InvalidId
from pymongo import ReturnDocument


class ObjectiveRepository:
    def __init__(self, database):
        self.collection = database["objectives"]

    @staticmethod
    def _to_objective(document):
        return {"id": str(document["_id"]), "name": document["name"], "priority": document["priority"]}

    def create(self, data):
        document = dict(data)
        document["_id"] = self.collection.insert_one(document).inserted_id
        return self._to_objective(document)

    def list(self):
        return [self._to_objective(document) for document in self.collection.find({})]

    def get(self, objective_id):
        try:
            object_id = ObjectId(objective_id)
        except (InvalidId, TypeError):
            return None
        document = self.collection.find_one({"_id": object_id})
        return self._to_objective(document) if document else None

    def update(self, objective_id, changes):
        try:
            object_id = ObjectId(objective_id)
        except (InvalidId, TypeError):
            return None
        document = self.collection.find_one_and_update(
            {"_id": object_id}, {"$set": changes}, return_document=ReturnDocument.AFTER,
        )
        return self._to_objective(document) if document else None
