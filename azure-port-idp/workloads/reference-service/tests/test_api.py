from fastapi.testclient import TestClient
from app.main import app

client = TestClient(app)

def test_live():
    response = client.get("/health/live")
    assert response.status_code == 200
    assert response.json()["status"] == "alive"

def test_ready():
    assert client.get("/health/ready").status_code == 200

def test_greeting():
    response = client.get("/api/v1/greeting")
    assert response.status_code == 200
    assert "Backstage" in response.json()["message"]
