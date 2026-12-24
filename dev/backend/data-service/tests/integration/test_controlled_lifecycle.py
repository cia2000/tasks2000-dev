import http.client
import json
import os
from concurrent.futures import ThreadPoolExecutor
from pathlib import Path
import socket
import socketserver
import subprocess
import sys
from threading import Event
from time import monotonic
from uuid import uuid4

import httpx
import pytest
from bson import ObjectId
from fastapi import Request
from fastapi.testclient import TestClient
from pymongo import MongoClient

from app.api.appointments import appointment_service
from app.api.objectives import objective_service
from app.config import Settings
from app.main import create_app
from app.repositories.appointments import AppointmentRepository
from app.repositories.objectives import ObjectiveRepository
from app.services.appointments import AppointmentService
from app.services.objectives import ObjectiveService


pytestmark = pytest.mark.skipif(not os.getenv("TEST_MONGODB_URI"), reason="Configure TEST_MONGODB_URI")
SERVICE_DIR = Path(__file__).resolve().parents[2]


@pytest.fixture
def isolated_database():
    return f"tasks2000_test_{uuid4().hex}"


def settings(database, zone="Europe/Madrid"):
    return Settings(os.environ["TEST_MONGODB_URI"], database, (), zone)


def delete_created(database, collection, identifiers):
    with MongoClient(os.environ["TEST_MONGODB_URI"], serverSelectionTimeoutMS=2000) as mongo:
        for identifier in identifiers:
            mongo[database][collection].delete_one({"_id": ObjectId(identifier)})


def test_appointment_zone_snapshot_survives_controlled_change_with_mongodb(isolated_database):
    captured, release = Event(), Event()
    goal_ids = []
    title = f"P209-{uuid4().hex}"
    app = create_app(settings(isolated_database))

    class PausedObjectiveRepository(ObjectiveRepository):
        def get(self, objective_id):
            # La cita ya interpretó la hora con la zona capturada en la petición.
            captured.set()
            if not release.wait(10):
                raise TimeoutError("No se liberó la consulta de objetivo")
            return super().get(objective_id)

    def service(request: Request):
        return AppointmentService(
            AppointmentRepository(request.app.state.database),
            PausedObjectiveRepository(request.app.state.database),
            request.app.state.settings,
        )

    app.dependency_overrides[appointment_service] = service
    try:
        with TestClient(app) as client:
            response = client.post("/api/v1/objectives", json={"name": "Objetivo", "priority": "HIGH"})
            assert response.status_code == 201
            goal_id = response.json()["id"]
            goal_ids.append(goal_id)
            body = {
                "title": title, "localStart": "2027-04-15T10:00",
                "expectedTimeZone": "Europe/Madrid", "objectiveId": goal_id,
            }
            with ThreadPoolExecutor(max_workers=1) as executor:
                pending = executor.submit(client.post, "/api/v1/appointments", json=body)
                try:
                    assert captured.wait(10), "La petición no alcanzó el punto de sincronización"
                    # Sustitución artificial para comprobar la referencia de la petición;
                    # el servicio normal configura la zona al arrancar.
                    app.state.settings = settings(isolated_database, "UTC")
                    assert client.get("/api/v1/configuration").json()["appointmentTimeZone"] == "UTC"
                finally:
                    release.set()
                response = pending.result(timeout=10)
            assert response.status_code == 201
            appointment = response.json()
            assert appointment["startInstant"] == "2027-04-15T08:00:00Z"
            assert appointment["startTimeZone"] == "Europe/Madrid"
            with MongoClient(os.environ["TEST_MONGODB_URI"], serverSelectionTimeoutMS=2000) as mongo:
                stored = mongo[isolated_database]["tasks"].find_one({"_id": ObjectId(appointment["id"])})
                assert stored["startInstant"].isoformat() == "2027-04-15T08:00:00"
                assert stored["startTimeZone"] == "Europe/Madrid"
            response = client.post("/api/v1/appointments", json=body)
            assert response.status_code == 409
            assert response.json()["error"]["code"] == "TIME_ZONE_CHANGED"
            assert len(client.get("/api/v1/appointments?status=pending").json()) == 1
    finally:
        release.set()
        # Solo se eliminan documentos creados por este caso, localizados por su
        # título aleatorio incluso si una aserción falla después de la escritura.
        with MongoClient(os.environ["TEST_MONGODB_URI"], serverSelectionTimeoutMS=2000) as mongo:
            collection = mongo[isolated_database]["tasks"]
            for document in collection.find({"title": title}, {"_id": 1}):
                collection.delete_one({"_id": document["_id"]})
        delete_created(isolated_database, "objectives", goal_ids)


def test_concurrent_objective_updates_follow_write_order_not_response_order(isolated_database):
    first_written, release_first = Event(), Event()
    created = []
    app = create_app(settings(isolated_database))

    class PausedObjectiveRepository(ObjectiveRepository):
        def update(self, objective_id, changes):
            result = super().update(objective_id, changes)
            if changes.get("name") == "Primera":
                # La primera escritura terminó, pero su respuesta permanece retenida.
                first_written.set()
                if not release_first.wait(10):
                    raise TimeoutError("No se liberó la primera respuesta")
            return result

    def service(request: Request):
        return ObjectiveService(PausedObjectiveRepository(request.app.state.database))

    app.dependency_overrides[objective_service] = service
    try:
        with TestClient(app) as client:
            response = client.post("/api/v1/objectives", json={"name": "Inicial", "priority": "HIGH"})
            assert response.status_code == 201
            objective_id = response.json()["id"]
            created.append(objective_id)
            url = f"/api/v1/objectives/{objective_id}"
            with ThreadPoolExecutor(max_workers=1) as executor:
                first = executor.submit(client.patch, url, json={"name": "Primera"})
                try:
                    assert first_written.wait(10), "La primera escritura no alcanzó el punto de sincronización"
                    assert not first.done()
                    assert client.get(url).json()["name"] == "Primera"
                    second = client.patch(url, json={"name": "Segunda"})
                    assert second.status_code == 200
                    assert second.json()["name"] == "Segunda"
                    assert client.get(url).json()["name"] == "Segunda"
                    assert not first.done()
                finally:
                    release_first.set()
                first_response = first.result(timeout=10)
            assert first_response.status_code == 200
            assert first_response.json()["name"] == "Primera"
            # La última respuesta recibida no revierte la segunda escritura.
            assert client.get(url).json()["name"] == "Segunda"
    finally:
        release_first.set()
        delete_created(isolated_database, "objectives", created)


def free_port():
    with socket.socket() as sock:
        sock.bind(("127.0.0.1", 0))
        return sock.getsockname()[1]


def start_service(database):
    port = free_port()
    env = dict(
        os.environ, MONGODB_URI=os.environ["TEST_MONGODB_URI"],
        MONGODB_DATABASE=database, APPOINTMENT_TIME_ZONE="Europe/Madrid",
        CORS_ORIGINS="http://localhost:3000",
    )
    process = subprocess.Popen(
        [sys.executable, "-m", "uvicorn", "app.main:app", "--host", "127.0.0.1", "--port", str(port)],
        cwd=SERVICE_DIR, env=env, stdout=subprocess.DEVNULL, stderr=subprocess.DEVNULL,
    )
    client = httpx.Client(base_url=f"http://127.0.0.1:{port}", timeout=5, trust_env=False)
    deadline = monotonic() + 20
    try:
        while monotonic() < deadline:
            if process.poll() is not None:
                raise RuntimeError(f"El proceso de API terminó con código {process.returncode}")
            try:
                if client.get("/health/ready").status_code == 200:
                    return process, client
            except httpx.HTTPError:
                pass
            Event().wait(0.1)
        raise TimeoutError("La API aislada no estuvo lista")
    except Exception:
        client.close()
        stop_service(process)
        raise


def stop_service(process):
    if process and process.poll() is None:
        process.terminate()
        try:
            process.wait(timeout=10)
        except subprocess.TimeoutExpired:
            process.kill()
            process.wait(timeout=10)


def test_new_data_survives_actual_api_process_restart(isolated_database):
    process = client = None
    item_ids, goal_ids = [], []
    try:
        process, client = start_service(isolated_database)
        first_pid = process.pid
        response = client.post("/api/v1/objectives", json={"name": "Objetivo", "priority": "HIGH"})
        assert response.status_code == 201
        objective = response.json()
        goal_ids.append(objective["id"])
        response = client.post("/api/v1/tasks", json={"title": "Tarea", "objectiveId": objective["id"]})
        assert response.status_code == 201
        task = response.json()
        item_ids.append(task["id"])
        task_url = f"/api/v1/tasks/{task['id']}"
        response = client.patch(task_url + "/classification", json={"important": True, "urgent": False})
        assert response.status_code == 200
        task = response.json()
        response = client.post("/api/v1/appointments", json={
            "title": "Cita", "localStart": "2027-04-15T10:00",
            "expectedTimeZone": "Europe/Madrid", "objectiveId": objective["id"],
        })
        assert response.status_code == 201
        appointment = response.json()
        item_ids.append(appointment["id"])
        client.close()
        client = None
        stop_service(process)
        assert process.poll() is not None
        process, client = start_service(isolated_database)
        assert process.pid != first_pid
        assert client.get("/api/v1/objectives/" + objective["id"]).json() == objective
        assert client.get(task_url).json() == task
        assert client.get(task_url + "/objective").json() == {"objective": objective}
        url = f"/api/v1/appointments/{appointment['id']}"
        assert client.get(url).json() == appointment
        assert client.get(url + "/objective").json() == {"objective": objective}
        with MongoClient(os.environ["TEST_MONGODB_URI"], serverSelectionTimeoutMS=2000) as mongo:
            collection = mongo[isolated_database]["tasks"]
            assert collection.find_one({"_id": ObjectId(task["id"])})["type"] == "ANYTIME"
            assert collection.find_one({"_id": ObjectId(appointment["id"])})["type"] == "FIXED"
    finally:
        if client:
            client.close()
        stop_service(process)
        delete_created(isolated_database, "tasks", item_ids)
        delete_created(isolated_database, "objectives", goal_ids)


def test_lost_create_response_leaves_result_uncertain_without_retry(isolated_database):
    process = client = None
    title = f"P217-{uuid4().hex}"
    observed = {"requests": 0}
    try:
        process, client = start_service(isolated_database)
        upstream_port = client.base_url.port

        class DropResponseHandler(socketserver.StreamRequestHandler):
            def handle(self):
                observed["requests"] += 1
                try:
                    self.connection.settimeout(10)
                    method, path, _ = self.rfile.readline().decode("ascii").strip().split(" ", 2)
                    headers = http.client.parse_headers(self.rfile)
                    body = self.rfile.read(int(headers["Content-Length"]))
                    upstream = http.client.HTTPConnection("127.0.0.1", upstream_port, timeout=10)
                    try:
                        upstream.request(
                            method, path, body=body,
                            headers={"Content-Type": headers["Content-Type"], "Connection": "close"},
                        )
                        response = upstream.getresponse()
                        observed["upstream_status"] = response.status
                        observed["upstream_body"] = response.read()
                    finally:
                        upstream.close()
                    # Se cierra la conexión real sin entregar bytes de respuesta.
                    self.connection.shutdown(socket.SHUT_RDWR)
                except Exception as exc:
                    observed["error"] = repr(exc)
                    raise

        with socketserver.TCPServer(("127.0.0.1", 0), DropResponseHandler) as proxy:
            proxy.timeout = 10
            proxy_port = proxy.server_address[1]
            with ThreadPoolExecutor(max_workers=1) as executor:
                handling = executor.submit(proxy.handle_request)
                with httpx.Client(
                    base_url=f"http://127.0.0.1:{proxy_port}", timeout=10, trust_env=False,
                    transport=httpx.HTTPTransport(retries=0),
                ) as uncertain_client:
                    with pytest.raises(httpx.RemoteProtocolError):
                        uncertain_client.post("/api/v1/appointments", json={
                            "title": title, "localStart": "2027-04-15T10:00",
                            "expectedTimeZone": "Europe/Madrid",
                        })
                handling.result(timeout=15)
        assert observed["requests"] == 1
        assert "error" not in observed
        # Solo el intermediario instrumentado vio el 201; el cliente no lo recibió.
        assert observed["upstream_status"] == 201
        upstream_appointment = json.loads(observed["upstream_body"])
        response = client.get("/api/v1/appointments?status=pending")
        assert response.status_code == 200
        matches = [item for item in response.json() if item["title"] == title]
        assert len(matches) == 1
        assert matches[0]["id"] == upstream_appointment["id"]
        assert client.get("/api/v1/appointments/" + matches[0]["id"]).json() == matches[0]
        with MongoClient(os.environ["TEST_MONGODB_URI"], serverSelectionTimeoutMS=2000) as mongo:
            assert mongo[isolated_database]["tasks"].count_documents({"title": title, "type": "FIXED"}) == 1
    finally:
        if client:
            client.close()
        stop_service(process)
        # El título es único de esta prueba; se eliminan únicamente sus documentos.
        with MongoClient(os.environ["TEST_MONGODB_URI"], serverSelectionTimeoutMS=2000) as mongo:
            collection = mongo[isolated_database]["tasks"]
            for document in collection.find({"title": title}, {"_id": 1}):
                collection.delete_one({"_id": document["_id"]})
