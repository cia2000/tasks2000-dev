from unittest.mock import Mock

import pytest
from fastapi.testclient import TestClient
from pymongo.errors import PyMongoError

from app.api.objectives import objective_service
from app.main import create_app
from app.services.objectives import ObjectiveService


@pytest.fixture
def api():
    repository = Mock()
    app = create_app()
    app.dependency_overrides[objective_service] = lambda: ObjectiveService(repository)
    with TestClient(app) as client:
        yield client, repository


@pytest.mark.parametrize("priority", ["HIGH", "MEDIUM", "LOW"])
def test_create_and_partial_update(api, priority):
    client, repository = api
    repository.create.return_value = {"id": "id", "name": "Curso", "priority": priority}
    response = client.post("/api/v1/objectives", json={"name": "  Curso  ", "priority": priority})
    assert response.status_code == 201
    assert response.json() == {"id": "id", "name": "Curso", "priority": priority}
    repository.create.assert_called_once_with({"name": "Curso", "priority": priority})

    repository.update.return_value = response.json()
    assert client.patch("/api/v1/objectives/id", json={"name": "  Curso  "}).status_code == 200
    repository.update.assert_called_with("id", {"name": "Curso"})
    assert client.patch("/api/v1/objectives/id", json={"priority": priority}).status_code == 200
    repository.update.assert_called_with("id", {"priority": priority})
    assert client.patch("/api/v1/objectives/id", json={"name": " Curso ", "priority": priority}).status_code == 200
    repository.update.assert_called_with("id", {"name": "Curso", "priority": priority})


@pytest.mark.parametrize(
    "body",
    [{}, {"name": "  ", "priority": "HIGH"}, {"name": None, "priority": "HIGH"},
     {"name": "A", "priority": None}, {"name": "A", "priority": "high"},
     {"name": "A", "priority": "HIGH", "parentId": "id"}, {"name": "A"}],
)
def test_invalid_create_does_not_write(api, body):
    client, repository = api
    response = client.post("/api/v1/objectives", json=body)
    assert response.status_code == 422
    assert response.json()["error"]["code"] == "VALIDATION_ERROR"
    repository.create.assert_not_called()


@pytest.mark.parametrize(
    "body",
    [{}, {"name": None}, {"priority": None}, {"name": " "}, {"priority": "urgent"},
     {"parentId": "id"}, {"name": "A", "extra": True}],
)
def test_invalid_update_does_not_write(api, body):
    client, repository = api
    response = client.patch("/api/v1/objectives/id", json=body)
    assert response.status_code == 422
    assert response.json()["error"]["code"] == "VALIDATION_ERROR"
    repository.update.assert_not_called()


def test_list_not_found_and_database_error(api):
    client, repository = api
    repository.list.return_value = []
    assert client.get("/api/v1/objectives").json() == []
    repository.get.return_value = None
    repository.update.return_value = None
    for response in (
        client.get("/api/v1/objectives/missing"),
        client.patch("/api/v1/objectives/missing", json={"name": "Nuevo"}),
    ):
        assert response.status_code == 404
        assert response.json()["error"]["code"] == "OBJECTIVE_NOT_FOUND"
    repository.list.side_effect = PyMongoError("test")
    response = client.get("/api/v1/objectives")
    assert response.status_code == 503
    assert response.json()["error"]["code"] == "DATABASE_UNAVAILABLE"


def test_openapi_documents_nonempty_nonnullable_patch(api):
    client, _ = api
    schema = client.get("/openapi.json").json()["components"]["schemas"]["ObjectiveUpdate"]
    assert schema["minProperties"] == 1
    assert schema["additionalProperties"] is False
    assert schema["properties"]["name"]["type"] == "string"
    assert schema["properties"]["priority"]["type"] == "string"
