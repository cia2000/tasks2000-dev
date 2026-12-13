from fastapi.testclient import TestClient

from app.main import create_app


def test_title_validation_and_missing_status():
    with TestClient(create_app()) as client:
        for title in ("", "   "):
            response = client.post("/api/v1/tasks", json={"title": title})
            assert response.status_code == 422
            assert response.json()["error"]["details"][0]["field"] == "title"
        assert client.get("/api/v1/tasks").status_code == 422
        assert client.get("/api/v1/tasks?status=completed").status_code == 422
        assert client.get("/api/v1/tasks/invalid").status_code == 404


def test_openapi_documents_error_format():
    with TestClient(create_app()) as client:
        schema = client.get("/openapi.json").json()
        response = schema["paths"]["/api/v1/tasks"]["post"]["responses"]["422"]
        assert response["content"]["application/json"]["schema"]["$ref"].endswith("/ErrorResponse")
