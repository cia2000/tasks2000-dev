from fastapi.testclient import TestClient
from pymongo.errors import ServerSelectionTimeoutError

from app.config import Settings
from app.main import create_app


def test_live():
    with TestClient(create_app()) as client:
        assert client.get("/health/live").json() == {"status": "ok"}


def test_ready_reports_database_failure():
    class Unavailable:
        def command(self, name):
            raise ServerSelectionTimeoutError("unavailable")

    with TestClient(create_app()) as client:
        client.app.state.database = Unavailable()
        response = client.get("/health/ready")
        assert response.status_code == 503
        assert response.json()["error"]["code"] == "DATABASE_UNAVAILABLE"


def test_cors_is_configurable():
    settings = Settings("mongodb://localhost:27017", "test", ("http://localhost:3000",))
    with TestClient(create_app(settings)) as client:
        response = client.get("/health/live", headers={"Origin": "http://localhost:3000"})
        assert response.headers["access-control-allow-origin"] == "http://localhost:3000"
