from datetime import datetime, timezone
from unittest.mock import Mock

import pytest
from fastapi.testclient import TestClient

from app.api.tasks import task_service
from app.config import Settings
from app.main import create_app
from app.services.appointment_time import (
    AppointmentTimeError,
    configured_zone,
    interpret_local_start,
)
from app.services.tasks import TaskService


def settings(zone):
    return Settings("mongodb://localhost:27017", "test", (), zone)


def test_configuration_is_loaded_from_environment(monkeypatch):
    monkeypatch.setenv("APPOINTMENT_TIME_ZONE", "Europe/Madrid")
    assert Settings.from_env().appointment_time_zone == "Europe/Madrid"
    monkeypatch.delenv("APPOINTMENT_TIME_ZONE")
    assert Settings.from_env().appointment_time_zone is None


def test_configuration_endpoint():
    with TestClient(create_app(settings("Europe/Madrid"))) as client:
        response = client.get("/api/v1/configuration")
        assert response.status_code == 200
        assert response.json() == {"appointmentTimeZone": "Europe/Madrid"}
        operation = client.get("/openapi.json").json()["paths"]["/api/v1/configuration"]["get"]
        assert "503" in operation["responses"]


@pytest.mark.parametrize("zone", [None, "", "Not/AZone", "/etc/localtime", "../Madrid"])
def test_missing_or_invalid_zone_does_not_disable_task_routes(zone):
    repository = Mock()
    repository.pending.return_value = []
    app = create_app(settings(zone))
    app.dependency_overrides[task_service] = lambda: TaskService(repository, Mock())
    with TestClient(app) as client:
        response = client.get("/api/v1/configuration")
        assert response.status_code == 503
        assert response.json()["error"]["code"] == "TIME_ZONE_UNAVAILABLE"
        assert client.get("/api/v1/tasks?status=pending").json() == []


def test_valid_time_is_unambiguous_and_utc():
    zone = configured_zone("Europe/Madrid")
    assert interpret_local_start("2027-04-15T10:00", "Europe/Madrid", zone) == datetime(
        2027, 4, 15, 8, 0, tzinfo=timezone.utc
    )
    assert interpret_local_start("2027-01-15T10:00", "Europe/Madrid", zone) == datetime(
        2027, 1, 15, 9, 0, tzinfo=timezone.utc
    )
    assert interpret_local_start("2027-04-15T10:00", "UTC", configured_zone("UTC")) == datetime(
        2027, 4, 15, 10, 0, tzinfo=timezone.utc
    )


@pytest.mark.parametrize(
    ("local", "code"),
    [
        ("2027-03-28T02:30", "LOCAL_TIME_NONEXISTENT"),
        ("2027-10-31T02:30", "LOCAL_TIME_AMBIGUOUS"),
    ],
)
def test_daylight_saving_gap_and_overlap(local, code):
    with pytest.raises(AppointmentTimeError) as error:
        interpret_local_start(local, "Europe/Madrid", configured_zone("Europe/Madrid"))
    assert (error.value.status, error.value.code) == (422, code)


@pytest.mark.parametrize(
    "local",
    ["2027-02-30T10:00", "2027-04-15T25:00", "2027-04-15T10:00:00",
     "2027-04-15T10:00Z", "2027-04-15T10:00+02:00", "2027-4-15T10:00", None],
)
def test_invalid_local_format(local):
    with pytest.raises(AppointmentTimeError) as error:
        interpret_local_start(local, "Europe/Madrid", configured_zone("Europe/Madrid"))
    assert (error.value.status, error.value.code) == (422, "VALIDATION_ERROR")


def test_zone_change_rejected_and_snapshot_remains_consistent():
    first = configured_zone("Europe/Madrid")
    second = configured_zone("UTC")
    with pytest.raises(AppointmentTimeError) as error:
        interpret_local_start("2027-04-15T10:00", first.name, second)
    assert (error.value.status, error.value.code) == (409, "TIME_ZONE_CHANGED")
    assert interpret_local_start("2027-04-15T10:00", first.name, first) == datetime(
        2027, 4, 15, 8, 0, tzinfo=timezone.utc
    )
