from datetime import datetime, timezone
from unittest.mock import Mock

import pytest
from bson import ObjectId
from fastapi.testclient import TestClient
from pymongo.errors import PyMongoError

from app.api.appointments import appointment_service
from app.config import Settings
from app.main import create_app
from app.services.appointments import AppointmentService


@pytest.fixture
def api():
    appointments, objectives = Mock(), Mock()
    app = create_app(Settings("mongodb://localhost:27017", "test", (), "Europe/Madrid"))
    app.dependency_overrides[appointment_service] = lambda: AppointmentService(
        appointments, objectives, app.state.settings,
    )
    with TestClient(app) as client:
        yield client, appointments, objectives


def payload(**changes):
    return {"title": " Cita ", "localStart": "2027-04-15T10:00", "expectedTimeZone": "Europe/Madrid", **changes}


def test_create_uses_original_zone_and_objective_without_changing_response_contract(api):
    client, appointments, objectives = api
    goal_id = str(ObjectId())
    goal = {"id": goal_id, "name": "Curso", "priority": "HIGH"}
    objectives.get.return_value = goal
    appointments.create.side_effect = lambda data: {**data, "id": "cita"}
    response = client.post("/api/v1/appointments", json=payload(objectiveId=goal_id))
    assert response.status_code == 201
    assert response.json() == {
        "id": "cita", "type": "FIXED", "title": "Cita", "description": None,
        "status": "pending", "startInstant": "2027-04-15T08:00:00Z",
        "startTimeZone": "Europe/Madrid", "objective": goal,
    }
    document = appointments.create.call_args.args[0]
    assert document["startInstant"] == datetime(2027, 4, 15, 8, tzinfo=timezone.utc)
    assert document["startTimeZone"] == "Europe/Madrid"
    assert document["objectiveId"] == ObjectId(goal_id)
    assert objectives.get.call_count == 1


@pytest.mark.parametrize(
    ("changes", "status", "code"),
    [
        ({"localStart": "2027-03-28T02:30"}, 422, "LOCAL_TIME_NONEXISTENT"),
        ({"localStart": "2027-10-31T02:30"}, 422, "LOCAL_TIME_AMBIGUOUS"),
        ({"localStart": "2027-02-30T10:00"}, 422, "VALIDATION_ERROR"),
        ({"expectedTimeZone": "UTC"}, 409, "TIME_ZONE_CHANGED"),
        ({"title": "  "}, 422, "VALIDATION_ERROR"),
        ({"unexpected": True}, 422, "VALIDATION_ERROR"),
    ],
)
def test_invalid_appointment_is_not_created(api, changes, status, code):
    client, appointments, _ = api
    response = client.post("/api/v1/appointments", json=payload(**changes))
    assert (response.status_code, response.json()["error"]["code"]) == (status, code)
    appointments.create.assert_not_called()


def test_unavailable_zone_or_nonexistent_objective_does_not_create(api):
    client, appointments, objectives = api
    client.app.state.settings = Settings("mongodb://localhost:27017", "test", (), None)
    response = client.post("/api/v1/appointments", json=payload())
    assert (response.status_code, response.json()["error"]["code"]) == (503, "TIME_ZONE_UNAVAILABLE")
    client.app.state.settings = Settings("mongodb://localhost:27017", "test", (), "Europe/Madrid")
    objectives.get.return_value = None
    response = client.post("/api/v1/appointments", json=payload(objectiveId=str(ObjectId())))
    assert (response.status_code, response.json()["error"]["code"]) == (404, "OBJECTIVE_NOT_FOUND")
    appointments.create.assert_not_called()


def test_zone_snapshot_is_used_when_configuration_changes_during_creation(api):
    client, appointments, objectives = api
    goal_id = str(ObjectId())

    def change_config(_):
        client.app.state.settings = Settings("mongodb://localhost:27017", "test", (), "UTC")
        return {"id": goal_id, "name": "Curso", "priority": "HIGH"}

    objectives.get.side_effect = change_config
    appointments.create.side_effect = lambda data: {**data, "id": "cita"}
    response = client.post("/api/v1/appointments", json=payload(objectiveId=goal_id))
    assert response.status_code == 201
    assert response.json()["startTimeZone"] == "Europe/Madrid"
    assert response.json()["startInstant"] == "2027-04-15T08:00:00Z"
    assert appointments.create.call_args.args[0]["startTimeZone"] == "Europe/Madrid"


def test_association_missing_and_invalid_input(api):
    client, appointments, objectives = api
    appointments.get.return_value = None
    for response in (
        client.get("/api/v1/appointments/missing"),
        client.get("/api/v1/appointments/missing/objective"),
        client.put("/api/v1/appointments/missing/objective", json={"objectiveId": None}),
    ):
        assert (response.status_code, response.json()["error"]["code"]) == (404, "APPOINTMENT_NOT_FOUND")
    appointments.get.return_value = {"id": "cita"}
    objectives.get.return_value = None
    assert client.get("/api/v1/appointments/cita/objective").json() == {"objective": None}
    assert client.put("/api/v1/appointments/cita/objective", json={}).status_code == 422
    response = client.put("/api/v1/appointments/cita/objective", json={"objectiveId": "missing"})
    assert (response.status_code, response.json()["error"]["code"]) == (404, "OBJECTIVE_NOT_FOUND")
    appointments.set_objective.assert_not_called()


@pytest.mark.parametrize("field", ["title", "localStart", "expectedTimeZone"])
@pytest.mark.parametrize("omitted", [True, False])
def test_required_fields_omitted_or_null_are_rejected_without_write(api, field, omitted):
    client, appointments, _ = api
    body = payload()
    if omitted:
        del body[field]
    else:
        body[field] = None
    response = client.post("/api/v1/appointments", json=body)
    assert response.status_code == 422
    assert response.json()["error"]["code"] == "VALIDATION_ERROR"
    appointments.create.assert_not_called()


@pytest.mark.parametrize(
    "local",
    ["2027-02-30T10:00", "2027-04-15T25:00", "2027-04-15T10:00:00",
     "2027-04-15T10:00Z", "2027-04-15T10:00+02:00", "2027-4-15T10:00"],
)
def test_invalid_local_format_is_rejected_by_http_without_write(api, local):
    client, appointments, _ = api
    response = client.post("/api/v1/appointments", json=payload(localStart=local))
    assert response.status_code == 422
    assert response.json()["error"]["code"] == "VALIDATION_ERROR"
    appointments.create.assert_not_called()


@pytest.mark.parametrize("write_occurred", [False, True])
def test_write_error_cannot_distinguish_failure_before_and_after_write(api, write_occurred):
    client, appointments, _ = api
    simulated_writes = []

    def failed_create(document):
        if write_occurred:
            simulated_writes.append(document)
        raise PyMongoError("fallo simulado antes o después de escribir")

    appointments.create.side_effect = failed_create
    response = client.post("/api/v1/appointments", json=payload())
    assert response.status_code == 503
    assert response.json() == {"error": {
        "code": "DATABASE_UNAVAILABLE",
        "message": "No se puede acceder a la base de datos.",
        "details": [],
    }}
    assert len(simulated_writes) == (1 if write_occurred else 0)
