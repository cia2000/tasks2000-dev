from fastapi.testclient import TestClient

from app.main import create_app


def test_example_reports_router_is_registered():
    with TestClient(create_app()) as client:
        response = client.get("/api/v1/reports")
        assert response.status_code == 200
        assert response.json() == []
        operation = client.get("/openapi.json").json()["paths"]["/api/v1/reports"]["get"]
        assert "reports" in operation["tags"]
        assert "Ejemplo didáctico" in operation["description"]
