import os
from uuid import uuid4

import pytest
from fastapi.testclient import TestClient
from bson import ObjectId
from pymongo import MongoClient

from app.config import Settings
from app.main import create_app


@pytest.fixture
def test_database():
    # No se acepta un nombre de base suministrado externamente y no se borra
    # la base: cada ejecución usa un nombre exclusivo y limpia solo sus documentos.
    return f"tasks2000_test_{uuid4().hex}"


@pytest.mark.skipif(not os.getenv("TEST_MONGODB_URI"), reason="Configure TEST_MONGODB_URI")
def test_database_connection(test_database):
    settings = Settings(os.environ["TEST_MONGODB_URI"], test_database, ())
    with TestClient(create_app(settings)) as client:
        assert client.get("/health/ready").json() == {"status": "ok"}


@pytest.mark.skipif(not os.getenv("TEST_MONGODB_URI"), reason="Configure TEST_MONGODB_URI")
@pytest.mark.parametrize("description", [None, "Detalle"])
def test_create_and_retrieve_task(description, test_database):
    uri = os.environ["TEST_MONGODB_URI"]
    database = test_database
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
def test_complete_task_persists_and_is_idempotent(classified, test_database):
    uri = os.environ["TEST_MONGODB_URI"]
    settings = Settings(uri, test_database, ())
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
                mongo[test_database]["tasks"].delete_one({"_id": ObjectId(created_id)})


@pytest.mark.skipif(not os.getenv("TEST_MONGODB_URI"), reason="Configure TEST_MONGODB_URI")
def test_task_routes_exclude_fixed_documents(test_database):
    uri = os.environ["TEST_MONGODB_URI"]
    settings = Settings(uri, test_database, ())
    fixed_id = ObjectId()
    fixed = {
        "_id": fixed_id, "type": "FIXED", "title": "Cita de prueba",
        "description": None, "status": "pending", "important": None, "urgent": None,
    }
    try:
        with MongoClient(uri, serverSelectionTimeoutMS=2000) as mongo:
            collection = mongo[test_database]["tasks"]
            collection.insert_one(fixed.copy())
            with TestClient(create_app(settings)) as client:
                task = client.post("/api/v1/tasks", json={"title": "Tarea"})
                assert task.status_code == 201
                task_id = ObjectId(task.json()["id"])
                try:
                    assert set(task.json()) == {"id", "title", "description", "status", "important", "urgent"}
                    assert collection.find_one({"_id": task_id})["type"] == "ANYTIME"
                    assert client.get("/api/v1/tasks?status=pending").json() == [task.json()]
                    assert client.get(f"/api/v1/tasks/{fixed_id}").status_code == 404
                    assert client.patch(
                        f"/api/v1/tasks/{fixed_id}/classification",
                        json={"important": True, "urgent": True},
                    ).status_code == 404
                    assert client.patch(f"/api/v1/tasks/{fixed_id}/complete").status_code == 404
                    assert collection.find_one({"_id": fixed_id}) == fixed
                finally:
                    collection.delete_one({"_id": task_id})
    finally:
        with MongoClient(uri, serverSelectionTimeoutMS=2000) as mongo:
            mongo[test_database]["tasks"].delete_one({"_id": fixed_id})


@pytest.mark.skipif(not os.getenv("TEST_MONGODB_URI"), reason="Configure TEST_MONGODB_URI")
def test_objectives_persist_allow_duplicate_names_and_partial_updates(test_database):
    uri = os.environ["TEST_MONGODB_URI"]
    settings = Settings(uri, test_database, ())
    created_ids = []
    try:
        with TestClient(create_app(settings)) as client:
            assert client.get("/api/v1/objectives").json() == []
            for priority in ("HIGH", "MEDIUM", "LOW"):
                response = client.post("/api/v1/objectives", json={"name": " Curso ", "priority": priority})
                assert response.status_code == 201
                objective = response.json()
                created_ids.append(objective["id"])
                assert objective == {"id": objective["id"], "name": "Curso", "priority": priority}
            assert len(set(created_ids)) == 3
            assert {item["id"] for item in client.get("/api/v1/objectives").json()} == set(created_ids)
            url = f"/api/v1/objectives/{created_ids[0]}"
            assert client.patch(url, json={"name": " Nuevo "}).json() == {
                "id": created_ids[0], "name": "Nuevo", "priority": "HIGH",
            }
            assert client.patch(url, json={"priority": "LOW"}).json() == {
                "id": created_ids[0], "name": "Nuevo", "priority": "LOW",
            }
            assert client.patch(url, json={"name": None}).status_code == 422
            assert client.get("/api/v1/objectives/not-an-id").json()["error"]["code"] == "OBJECTIVE_NOT_FOUND"
            assert client.patch(f"/api/v1/objectives/{ObjectId()}", json={"name": "X"}).status_code == 404
        with TestClient(create_app(settings)) as client:
            assert client.get(url).json() == {"id": created_ids[0], "name": "Nuevo", "priority": "LOW"}
    finally:
        with MongoClient(uri, serverSelectionTimeoutMS=2000) as mongo:
            for objective_id in created_ids:
                mongo[test_database]["objectives"].delete_one({"_id": ObjectId(objective_id)})


@pytest.mark.skipif(not os.getenv("TEST_MONGODB_URI"), reason="Configure TEST_MONGODB_URI")
def test_task_objectives_persist_and_reject_wrong_types(test_database):
    uri = os.environ["TEST_MONGODB_URI"]
    settings = Settings(uri, test_database, ())
    objective_ids, task_ids = [], []
    fixed_id = ObjectId()
    try:
        with MongoClient(uri, serverSelectionTimeoutMS=2000) as mongo:
            tasks = mongo[test_database]["tasks"]
            fixed = {"_id": fixed_id, "type": "FIXED", "title": "Cita", "status": "pending"}
            tasks.insert_one(fixed.copy())
            with TestClient(create_app(settings)) as client:
                for name in ("Primero", "Segundo"):
                    response = client.post("/api/v1/objectives", json={"name": name, "priority": "HIGH"})
                    assert response.status_code == 201
                    objective_ids.append(response.json()["id"])
                response = client.post("/api/v1/tasks", json={"title": "Sin objetivo"})
                assert response.status_code == 201
                task_ids.append(response.json()["id"])
                empty_url = f"/api/v1/tasks/{task_ids[-1]}/objective"
                assert client.get(empty_url).json() == {"objective": None}
                assert client.put(empty_url, json={"objectiveId": objective_ids[0]}).status_code == 200
                response = client.post("/api/v1/tasks", json={"title": "Tarea", "objectiveId": objective_ids[0]})
                assert response.status_code == 201
                task = response.json()
                task_ids.append(task["id"])
                assert set(task) == {"id", "title", "description", "status", "important", "urgent"}
                assert tasks.find_one({"_id": ObjectId(task["id"])})["objectiveId"] == ObjectId(objective_ids[0])
                url = f"/api/v1/tasks/{task['id']}/objective"
                assert client.get(url).json()["objective"]["id"] == objective_ids[0]
                assert client.patch(
                    f"/api/v1/tasks/{task['id']}/classification", json={"important": True, "urgent": False},
                ).status_code == 200
                assert client.put(url, json={"objectiveId": objective_ids[1]}).json()["objective"]["id"] == objective_ids[1]
                assert client.patch(
                    f"/api/v1/objectives/{objective_ids[1]}", json={"name": "Actual", "priority": "LOW"},
                ).status_code == 200
                assert client.get(url).json()["objective"] == {
                    "id": objective_ids[1], "name": "Actual", "priority": "LOW",
                }
                assert client.put(url, json={}).status_code == 422
                assert client.put(url, json={"objectiveId": str(ObjectId())}).status_code == 404
                assert client.get(url).json()["objective"]["id"] == objective_ids[1]
                assert client.put(url, json={"objectiveId": None}).json() == {"objective": None}
                assert client.get(f"/api/v1/tasks/{task['id']}").json()["important"] is True
                assert client.get(f"/api/v1/tasks/{task['id']}").json()["urgent"] is False
                assert client.get(f"/api/v1/tasks/{fixed_id}/objective").status_code == 404
                assert client.put(f"/api/v1/tasks/{fixed_id}/objective", json={"objectiveId": None}).status_code == 404
                assert tasks.find_one({"_id": fixed_id}) == fixed
                before = tasks.count_documents({})
                assert client.post("/api/v1/tasks", json={"title": "Inválida", "objectiveId": str(ObjectId())}).status_code == 404
                assert tasks.count_documents({}) == before
                assert client.put(url, json={"objectiveId": objective_ids[0]}).status_code == 200
            with TestClient(create_app(settings)) as client:
                assert client.get(url).json()["objective"]["id"] == objective_ids[0]
    finally:
        with MongoClient(uri, serverSelectionTimeoutMS=2000) as mongo:
            mongo[test_database]["tasks"].delete_one({"_id": fixed_id})
            for task_id in task_ids:
                mongo[test_database]["tasks"].delete_one({"_id": ObjectId(task_id)})
            for objective_id in objective_ids:
                mongo[test_database]["objectives"].delete_one({"_id": ObjectId(objective_id)})


@pytest.mark.skipif(not os.getenv("TEST_MONGODB_URI"), reason="Configure TEST_MONGODB_URI")
def test_appointments_time_order_associations_and_task_isolation(test_database):
    uri = os.environ["TEST_MONGODB_URI"]
    madrid = Settings(uri, test_database, (), "Europe/Madrid")
    utc = Settings(uri, test_database, (), "UTC")
    appointment_ids, objective_ids, task_ids = [], [], []
    try:
        with MongoClient(uri, serverSelectionTimeoutMS=2000) as mongo:
            collection = mongo[test_database]["tasks"]
            with TestClient(create_app(madrid)) as client:
                assert client.get("/api/v1/configuration").json() == {"appointmentTimeZone": "Europe/Madrid"}
                assert client.get("/api/v1/appointments?status=pending").json() == []
                task_response = client.post("/api/v1/tasks", json={"title": "Tarea"})
                assert task_response.status_code == 201
                task_ids.append(task_response.json()["id"])
                for name in ("Primero", "Segundo"):
                    response = client.post("/api/v1/objectives", json={"name": name, "priority": "HIGH"})
                    assert response.status_code == 201
                    objective_ids.append(response.json()["id"])
                body = {
                    "title": " Cita ", "description": "Detalle", "localStart": "2027-04-15T10:00",
                    "expectedTimeZone": "Europe/Madrid", "objectiveId": objective_ids[0],
                }
                response = client.post("/api/v1/appointments", json=body)
                assert response.status_code == 201
                appointment = response.json()
                appointment_ids.append(appointment["id"])
                assert appointment == {
                    "id": appointment["id"], "type": "FIXED", "title": "Cita",
                    "description": "Detalle", "status": "pending", "startInstant": "2027-04-15T08:00:00Z",
                    "startTimeZone": "Europe/Madrid",
                    "objective": {"id": objective_ids[0], "name": "Primero", "priority": "HIGH"},
                }
                stored = collection.find_one({"_id": ObjectId(appointment["id"])})
                assert stored["type"] == "FIXED"
                assert stored["startInstant"].isoformat() == "2027-04-15T08:00:00"
                assert stored["objectiveId"] == ObjectId(objective_ids[0])
                assert [item["id"] for item in client.get("/api/v1/tasks?status=pending").json()] == task_ids
                for path, method in (
                    (f"/api/v1/tasks/{appointment['id']}", "get"),
                    (f"/api/v1/tasks/{appointment['id']}/complete", "patch"),
                ):
                    assert getattr(client, method)(path).status_code == 404
                assert client.get(f"/api/v1/appointments/{task_ids[0]}").json()["error"]["code"] == "APPOINTMENT_NOT_FOUND"
                assert client.put(
                    f"/api/v1/appointments/{task_ids[0]}/objective", json={"objectiveId": None},
                ).status_code == 404
                url = f"/api/v1/appointments/{appointment['id']}/objective"
                assert client.get(url).json()["objective"]["id"] == objective_ids[0]
                assert client.put(url, json={"objectiveId": objective_ids[1]}).json()["objective"]["id"] == objective_ids[1]
                assert client.patch(f"/api/v1/objectives/{objective_ids[1]}", json={"name": "Actual", "priority": "LOW"}).status_code == 200
                assert client.get(f"/api/v1/appointments/{appointment['id']}").json()["objective"] == {
                    "id": objective_ids[1], "name": "Actual", "priority": "LOW",
                }
                assert client.put(url, json={}).status_code == 422
                assert client.put(url, json={"objectiveId": str(ObjectId())}).status_code == 404
                assert client.get(url).json()["objective"]["id"] == objective_ids[1]
                assert client.put(url, json={"objectiveId": None}).json() == {"objective": None}
                assert client.put(url, json={"objectiveId": objective_ids[0]}).status_code == 200

                before = collection.count_documents({})
                for changes, code, status in (
                    ({"localStart": "2027-03-28T02:30"}, "LOCAL_TIME_NONEXISTENT", 422),
                    ({"localStart": "2027-10-31T02:30"}, "LOCAL_TIME_AMBIGUOUS", 422),
                    ({"expectedTimeZone": "UTC"}, "TIME_ZONE_CHANGED", 409),
                    ({"objectiveId": str(ObjectId())}, "OBJECTIVE_NOT_FOUND", 404),
                ):
                    response = client.post("/api/v1/appointments", json={**body, **changes})
                    assert (response.status_code, response.json()["error"]["code"]) == (status, code)
                assert collection.count_documents({}) == before
            with TestClient(create_app(utc)) as client:
                old = client.get(f"/api/v1/appointments/{appointment_ids[0]}").json()
                assert old["startInstant"] == "2027-04-15T08:00:00Z"
                assert old["startTimeZone"] == "Europe/Madrid"
                assert old["objective"]["id"] == objective_ids[0]
                response = client.post("/api/v1/appointments", json={
                    "title": "Antes", "localStart": "2027-04-15T07:30", "expectedTimeZone": "UTC",
                })
                assert response.status_code == 201
                appointment_ids.append(response.json()["id"])
                assert [item["id"] for item in client.get("/api/v1/appointments?status=pending").json()] == [
                    appointment_ids[1], appointment_ids[0],
                ]
                assert client.get(f"/api/v1/appointments/{appointment_ids[1]}/objective").json() == {"objective": None}
                assert client.get("/api/v1/appointments/not-an-id").status_code == 404
    finally:
        with MongoClient(uri, serverSelectionTimeoutMS=2000) as mongo:
            for item_id in appointment_ids + task_ids:
                mongo[test_database]["tasks"].delete_one({"_id": ObjectId(item_id)})
            for objective_id in objective_ids:
                mongo[test_database]["objectives"].delete_one({"_id": ObjectId(objective_id)})
