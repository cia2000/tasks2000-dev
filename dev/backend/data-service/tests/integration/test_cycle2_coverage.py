import os
from uuid import uuid4

import pytest
from bson import ObjectId
from fastapi.testclient import TestClient
from pymongo import MongoClient

from app.config import Settings
from app.main import create_app


pytestmark = pytest.mark.skipif(not os.getenv("TEST_MONGODB_URI"), reason="Configure TEST_MONGODB_URI")


@pytest.fixture
def isolated_database():
    return f"tasks2000_test_{uuid4().hex}"


def settings(database, zone="Europe/Madrid"):
    return Settings(os.environ["TEST_MONGODB_URI"], database, (), zone)


def delete_created(database, collection, identifiers):
    with MongoClient(os.environ["TEST_MONGODB_URI"], serverSelectionTimeoutMS=2000) as mongo:
        for identifier in identifiers:
            mongo[database][collection].delete_one({"_id": ObjectId(identifier)})


def test_task_classification_and_completion_preserve_exact_cycle1_response(isolated_database):
    created = []
    try:
        with TestClient(create_app(settings(isolated_database))) as client:
            response = client.post("/api/v1/tasks", json={"title": "Tarea", "description": "Detalle"})
            assert response.status_code == 201
            task = response.json()
            created.append(task["id"])
            assert task == {
                "id": task["id"], "title": "Tarea", "description": "Detalle",
                "status": "pending", "important": None, "urgent": None,
            }
            url = f"/api/v1/tasks/{task['id']}"
            expected = {**task, "important": True, "urgent": False}
            response = client.patch(url + "/classification", json={"important": True, "urgent": False})
            assert response.status_code == 200
            assert response.json() == expected
            response = client.patch(url + "/complete")
            assert response.status_code == 200
            assert response.json() == {**expected, "status": "completed"}
    finally:
        delete_created(isolated_database, "tasks", created)


def test_all_cross_type_routes_reject_without_changing_either_item(isolated_database):
    created = []
    try:
        with TestClient(create_app(settings(isolated_database))) as client:
            task = client.post("/api/v1/tasks", json={"title": "Tarea"}).json()
            created.append(task["id"])
            appointment = client.post("/api/v1/appointments", json={
                "title": "Cita", "localStart": "2027-04-15T10:00", "expectedTimeZone": "Europe/Madrid",
            }).json()
            created.append(appointment["id"])
            with MongoClient(os.environ["TEST_MONGODB_URI"], serverSelectionTimeoutMS=2000) as mongo:
                collection = mongo[isolated_database]["tasks"]
                before_task = collection.find_one({"_id": ObjectId(task["id"])})
                before_appointment = collection.find_one({"_id": ObjectId(appointment["id"])})
                task_url = f"/api/v1/tasks/{appointment['id']}"
                appointment_url = f"/api/v1/appointments/{task['id']}"
                attempts = [
                    (client.get(task_url), "TASK_NOT_FOUND"),
                    (client.patch(task_url + "/classification", json={"important": True, "urgent": False}), "TASK_NOT_FOUND"),
                    (client.patch(task_url + "/complete"), "TASK_NOT_FOUND"),
                    (client.get(task_url + "/objective"), "TASK_NOT_FOUND"),
                    (client.put(task_url + "/objective", json={"objectiveId": None}), "TASK_NOT_FOUND"),
                    (client.get(appointment_url), "APPOINTMENT_NOT_FOUND"),
                    (client.get(appointment_url + "/objective"), "APPOINTMENT_NOT_FOUND"),
                    (client.put(appointment_url + "/objective", json={"objectiveId": None}), "APPOINTMENT_NOT_FOUND"),
                ]
                for response, code in attempts:
                    assert response.status_code == 404
                    assert response.json()["error"]["code"] == code
                assert collection.find_one({"_id": ObjectId(task["id"])}) == before_task
                assert collection.find_one({"_id": ObjectId(appointment["id"])}) == before_appointment
    finally:
        delete_created(isolated_database, "tasks", created)


def test_zone_change_and_invalid_configuration_leave_tasks_working(isolated_database):
    created = []
    try:
        with TestClient(create_app(settings(isolated_database))) as client:
            assert client.get("/api/v1/configuration").json() == {"appointmentTimeZone": "Europe/Madrid"}
            response = client.post("/api/v1/tasks", json={"title": "Con zona"})
            assert response.status_code == 201
            created.append(response.json()["id"])
        body = {"title": "Cita", "localStart": "2027-04-15T10:00", "expectedTimeZone": "Europe/Madrid"}
        with TestClient(create_app(settings(isolated_database, "UTC"))) as client:
            assert client.get("/api/v1/configuration").json() == {"appointmentTimeZone": "UTC"}
            response = client.post("/api/v1/appointments", json=body)
            assert response.status_code == 409
            assert response.json()["error"]["code"] == "TIME_ZONE_CHANGED"
        for zone in (None, "Not/AZone"):
            with TestClient(create_app(settings(isolated_database, zone))) as client:
                for response in (
                    client.get("/api/v1/configuration"),
                    client.post("/api/v1/appointments", json=body),
                ):
                    assert response.status_code == 503
                    assert response.json()["error"]["code"] == "TIME_ZONE_UNAVAILABLE"
                response = client.get("/api/v1/tasks?status=pending")
                assert response.status_code == 200
                assert {item["id"] for item in response.json()} == set(created)
                response = client.post("/api/v1/tasks", json={"title": "Sin zona"})
                assert response.status_code == 201
                created.append(response.json()["id"])
        with MongoClient(os.environ["TEST_MONGODB_URI"], serverSelectionTimeoutMS=2000) as mongo:
            assert mongo[isolated_database]["tasks"].count_documents({"type": "FIXED"}) == 0
    finally:
        delete_created(isolated_database, "tasks", created)


def test_appointments_sort_by_instant_when_local_order_is_opposite(isolated_database):
    created = []
    try:
        with TestClient(create_app(settings(isolated_database, "Europe/Madrid"))) as client:
            response = client.post("/api/v1/appointments", json={
                "title": "Madrid 10", "localStart": "2027-04-15T10:00", "expectedTimeZone": "Europe/Madrid",
            })
            assert response.status_code == 201
            madrid = response.json()
            created.append(madrid["id"])
        with TestClient(create_app(settings(isolated_database, "UTC"))) as client:
            response = client.post("/api/v1/appointments", json={
                "title": "UTC 09", "localStart": "2027-04-15T09:00", "expectedTimeZone": "UTC",
            })
            assert response.status_code == 201
            utc = response.json()
            created.append(utc["id"])
            assert madrid["startInstant"] == "2027-04-15T08:00:00Z"
            assert utc["startInstant"] == "2027-04-15T09:00:00Z"
            assert [item["id"] for item in client.get("/api/v1/appointments?status=pending").json()] == created
            assert client.get(f"/api/v1/appointments/{madrid['id']}").json()["startTimeZone"] == "Europe/Madrid"
    finally:
        delete_created(isolated_database, "tasks", created)


def test_unlink_persists_without_deleting_task_appointment_or_objective(isolated_database):
    item_ids, objective_ids = [], []
    config = settings(isolated_database)
    try:
        with TestClient(create_app(config)) as client:
            response = client.post("/api/v1/objectives", json={"name": "Objetivo", "priority": "HIGH"})
            assert response.status_code == 201
            objective_id = response.json()["id"]
            objective_ids.append(objective_id)
            response = client.post("/api/v1/tasks", json={"title": "Tarea", "objectiveId": objective_id})
            assert response.status_code == 201
            task_id = response.json()["id"]
            item_ids.append(task_id)
            response = client.post("/api/v1/appointments", json={
                "title": "Cita", "localStart": "2027-04-15T10:00",
                "expectedTimeZone": "Europe/Madrid", "objectiveId": objective_id,
            })
            assert response.status_code == 201
            appointment_id = response.json()["id"]
            item_ids.append(appointment_id)
            task_url = f"/api/v1/tasks/{task_id}"
            appointment_url = f"/api/v1/appointments/{appointment_id}"
            assert client.patch(task_url + "/classification", json={"important": True, "urgent": False}).status_code == 200
            for url in (task_url, appointment_url):
                response = client.put(url + "/objective", json={"objectiveId": None})
                assert response.status_code == 200
                assert response.json() == {"objective": None}
            assert client.get(f"/api/v1/objectives/{objective_id}").status_code == 200
            assert client.get(task_url).status_code == 200
            assert client.get(appointment_url).status_code == 200
        with TestClient(create_app(config)) as client:
            assert client.get(task_url + "/objective").json() == {"objective": None}
            assert client.get(appointment_url + "/objective").json() == {"objective": None}
            assert client.get(task_url).json()["important"] is True
            assert client.get(task_url).json()["urgent"] is False
            assert client.get(appointment_url).json()["objective"] is None
            assert client.get(f"/api/v1/objectives/{objective_id}").json()["name"] == "Objetivo"
    finally:
        delete_created(isolated_database, "tasks", item_ids)
        delete_created(isolated_database, "objectives", objective_ids)
