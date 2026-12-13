import os
from uuid import uuid4

import pytest
from fastapi.testclient import TestClient
from bson import ObjectId
from pymongo import MongoClient

from app.config import Settings
from app.main import create_app


@pytest.mark.skipif(not os.getenv("TEST_MONGODB_URI"), reason="Configure TEST_MONGODB_URI")
def test_database_connection():
    settings = Settings(os.environ["TEST_MONGODB_URI"], "tasks2000_test", ())
    with TestClient(create_app(settings)) as client:
        assert client.get("/health/ready").json() == {"status": "ok"}


@pytest.mark.skipif(not os.getenv("TEST_MONGODB_URI"), reason="Configure TEST_MONGODB_URI")
@pytest.mark.parametrize("description", [None, "Detalle"])
def test_create_and_retrieve_task(description):
    uri = os.environ["TEST_MONGODB_URI"]
    database = "tasks2000_test"
    settings = Settings(uri, database, ())
    created_id = None
    try:
        with TestClient(create_app(settings)) as client:
            title = f"Prueba {uuid4()}"
            payload = {"title": f"  {title}  "}
            if description is not None:
                payload["description"] = description
            response = client.post("/api/v1/tasks", json=payload)
            assert response.status_code == 201
            task = response.json()
            created_id = task["id"]
            assert task == {
                "id": created_id, "title": title, "description": description,
                "status": "pending", "important": None, "urgent": None,
            }
            assert client.get(f"/api/v1/tasks/{created_id}").json() == task
            assert task in client.get("/api/v1/tasks?status=pending").json()
            assert client.get(f"/api/v1/tasks/{ObjectId()}").status_code == 404
            url = f"/api/v1/tasks/{created_id}/classification"
            for important, urgent in ((True, True), (True, False), (False, True), (False, False), (None, True), (None, None)):
                response = client.patch(url, json={"important": important, "urgent": urgent})
                assert response.status_code == 200
                assert response.json()["important"] == important
                assert response.json()["urgent"] == urgent
                assert client.get(f"/api/v1/tasks/{created_id}").json() == response.json()
            task = client.get(f"/api/v1/tasks/{created_id}").json()
            assert client.patch(url, json={"important": True}).status_code == 422
            assert client.patch(url, json={"important": "true", "urgent": False}).status_code == 422
            assert client.patch("/api/v1/tasks/not-an-id/classification", json={"important": True, "urgent": False}).status_code == 404
        with TestClient(create_app(settings)) as client:
            assert client.get(f"/api/v1/tasks/{created_id}").json() == task
            with MongoClient(uri, serverSelectionTimeoutMS=2000) as mongo:
                mongo[database]["tasks"].update_one({"_id": ObjectId(created_id)}, {"$set": {"status": "completed"}})
            response = client.patch(url, json={"important": True, "urgent": True})
            assert response.status_code == 409
            assert response.json()["error"]["code"] == "TASK_ALREADY_COMPLETED"
    finally:
        if created_id:
            with MongoClient(uri, serverSelectionTimeoutMS=2000) as mongo:
                mongo[database]["tasks"].delete_one({"_id": ObjectId(created_id)})


@pytest.mark.skipif(not os.getenv("TEST_MONGODB_URI"), reason="Configure TEST_MONGODB_URI")
@pytest.mark.parametrize("classified", [False, True])
def test_complete_task_persists_and_is_idempotent(classified):
    uri = os.environ["TEST_MONGODB_URI"]
    settings = Settings(uri, "tasks2000_test", ())
    created_id = None
    try:
        with TestClient(create_app(settings)) as client:
            created_id = client.post("/api/v1/tasks", json={"title": f"Prueba {uuid4()}"}).json()["id"]
            if classified:
                assert client.patch(
                    f"/api/v1/tasks/{created_id}/classification",
                    json={"important": True, "urgent": True},
                ).status_code == 200
            url = f"/api/v1/tasks/{created_id}/complete"
            response = client.patch(url)
            assert response.status_code == 200
            task = response.json()
            assert task["status"] == "completed"
            assert task["important"] is (True if classified else None)
            assert client.patch(url).json() == task
            assert all(item["id"] != created_id for item in client.get("/api/v1/tasks?status=pending").json())
            assert client.patch("/api/v1/tasks/invalid/complete").status_code == 404
            assert client.patch(f"/api/v1/tasks/{ObjectId()}/complete").status_code == 404
        with TestClient(create_app(settings)) as client:
            assert client.get(f"/api/v1/tasks/{created_id}").json() == task
            assert client.patch(url).json() == task
    finally:
        if created_id:
            with MongoClient(uri, serverSelectionTimeoutMS=2000) as mongo:
                mongo["tasks2000_test"]["tasks"].delete_one({"_id": ObjectId(created_id)})
