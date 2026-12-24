from unittest.mock import Mock

import pytest
from bson import ObjectId
from fastapi.testclient import TestClient

from app.api.tasks import task_service
from app.main import create_app
from app.services.tasks import TaskService


@pytest.fixture
def api():
    tasks, objectives = Mock(), Mock()
    app = create_app()
    app.dependency_overrides[task_service] = lambda: TaskService(tasks, objectives)
    with TestClient(app) as client:
        yield client, tasks, objectives


def test_create_with_objective_and_missing_objective(api):
    client, tasks, objectives = api
    goal_id = str(ObjectId())
    objectives.get.return_value = {"id": goal_id, "name": "Curso", "priority": "HIGH"}
    tasks.create.return_value = {
        "id": "task", "title": "Tarea", "description": None, "status": "pending",
        "important": None, "urgent": None, "objectiveId": ObjectId(goal_id),
    }
    response = client.post("/api/v1/tasks", json={"title": "Tarea", "objectiveId": goal_id})
    assert response.status_code == 201
    assert set(response.json()) == {"id", "title", "description", "status", "important", "urgent"}
    assert tasks.create.call_args.args[0]["objectiveId"] == ObjectId(goal_id)
    tasks.create.reset_mock()
    objectives.get.return_value = None
    response = client.post("/api/v1/tasks", json={"title": "Tarea", "objectiveId": goal_id})
    assert response.status_code == 404
    assert response.json()["error"]["code"] == "OBJECTIVE_NOT_FOUND"
    tasks.create.assert_not_called()


def test_association_uses_current_values_and_null_detaches(api):
    client, tasks, objectives = api
    goal_id = str(ObjectId())
    goal = {"id": goal_id, "name": "Actual", "priority": "LOW"}
    tasks.get.return_value = {"id": "task", "objectiveId": ObjectId(goal_id)}
    objectives.get.return_value = goal
    assert client.get("/api/v1/tasks/task/objective").json() == {"objective": goal}
    tasks.set_objective.return_value = {"id": "task", "objectiveId": ObjectId(goal_id)}
    assert client.put("/api/v1/tasks/task/objective", json={"objectiveId": goal_id}).json() == {"objective": goal}
    tasks.set_objective.assert_called_with("task", ObjectId(goal_id))
    assert client.put("/api/v1/tasks/task/objective", json={"objectiveId": None}).json() == {"objective": None}
    tasks.set_objective.assert_called_with("task", None)


def test_invalid_or_missing_association_preserves_previous_value(api):
    client, tasks, objectives = api
    tasks.get.return_value = {"id": "task"}
    objectives.get.return_value = None
    for payload in ({}, {"objectiveId": 5}, {"objectiveId": None, "extra": 1}):
        response = client.put("/api/v1/tasks/task/objective", json=payload)
        assert response.status_code == 422
    response = client.put("/api/v1/tasks/task/objective", json={"objectiveId": "invalid"})
    assert response.status_code == 404
    assert response.json()["error"]["code"] == "OBJECTIVE_NOT_FOUND"
    tasks.set_objective.assert_not_called()
    tasks.get.return_value = None
    for response in (
        client.get("/api/v1/tasks/missing/objective"),
        client.put("/api/v1/tasks/missing/objective", json={"objectiveId": None}),
    ):
        assert response.status_code == 404
        assert response.json()["error"]["code"] == "TASK_NOT_FOUND"
