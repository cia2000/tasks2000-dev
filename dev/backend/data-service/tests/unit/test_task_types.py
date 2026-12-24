from unittest.mock import MagicMock, Mock

from bson import ObjectId
from fastapi.testclient import TestClient
from pymongo import ReturnDocument

from app.api.tasks import task_service
from app.main import create_app
from app.models.task import TaskCreate
from app.repositories.tasks import TaskRepository
from app.services.tasks import TaskService


def test_new_tasks_are_explicitly_anytime():
    repository = Mock()
    TaskService(repository, Mock()).create(TaskCreate(title=" Tarea "))
    repository.create.assert_called_once_with({
        "type": "ANYTIME",
        "title": "Tarea",
        "description": None,
        "status": "pending",
        "important": None,
        "urgent": None,
    })


def test_all_task_repository_operations_filter_by_type():
    database = MagicMock()
    collection = database.__getitem__.return_value
    collection.find.return_value = []
    collection.find_one.return_value = None
    collection.find_one_and_update.return_value = None
    repository = TaskRepository(database)
    task_id = ObjectId()

    assert repository.pending() == []
    collection.find.assert_called_once_with({"type": "ANYTIME", "status": "pending"})
    assert repository.get(str(task_id)) is None
    collection.find_one.assert_called_once_with({"_id": task_id, "type": "ANYTIME"})
    assert repository.classify_pending(str(task_id), True, False) is None
    collection.find_one_and_update.assert_called_with(
        {"_id": task_id, "type": "ANYTIME", "status": "pending"},
        {"$set": {"important": True, "urgent": False}},
        return_document=ReturnDocument.AFTER,
    )
    assert repository.complete(str(task_id)) is None
    collection.find_one_and_update.assert_called_with(
        {"_id": task_id, "type": "ANYTIME", "status": {"$in": ["pending", "completed"]}},
        {"$set": {"status": "completed"}},
        return_document=ReturnDocument.AFTER,
    )


def test_task_http_response_keeps_cycle_one_fields():
    task_id = str(ObjectId())
    repository = Mock()
    repository.create.return_value = {
        "id": task_id, "type": "ANYTIME", "title": "Tarea", "description": None,
        "status": "pending", "important": None, "urgent": None,
    }
    app = create_app()
    app.dependency_overrides[task_service] = lambda: TaskService(repository, Mock())
    with TestClient(app) as client:
        response = client.post("/api/v1/tasks", json={"title": "Tarea"})
    assert response.status_code == 201
    assert response.json() == {
        "id": task_id, "title": "Tarea", "description": None,
        "status": "pending", "important": None, "urgent": None,
    }
