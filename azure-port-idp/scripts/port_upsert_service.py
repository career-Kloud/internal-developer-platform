
"""Upsert a Port service entity after the GitHub repository has been created."""
import os
import requests

base = os.environ.get("PORT_API_BASE_URL", "https://api.port.io").rstrip("/")
client_id = os.environ["PORT_CLIENT_ID"]
client_secret = os.environ["PORT_CLIENT_SECRET"]
name = os.environ["SERVICE_NAME"]
org = os.environ["ORG"]
description = os.environ["SERVICE_DESCRIPTION"]
owner = os.environ["OWNER_TEAM"]

token_response = requests.post(
    f"{base}/v1/auth/access_token",
    json={"clientId": client_id, "clientSecret": client_secret},
    timeout=30,
)
token_response.raise_for_status()
token = token_response.json()["accessToken"]

payload = {
    "identifier": name,
    "title": name,
    "blueprint": "service",
    "properties": {
        "language": "Python",
        "lifecycle": "experimental",
        "repository-url": f"https://github.com/{org}/{name}",
        "documentation-url": f"https://github.com/{org}/{name}/blob/main/README.md",
        "deployment-environment": "dev",
        "criticality": "medium",
        "replica-count": 1,
        "internet-facing": False,
        "tags": ["golden-path", "fastapi"],
    },
    "relations": {"team": owner},
}

response = requests.post(
    f"{base}/v1/blueprints/service/entities?upsert=true",
    headers={"Authorization": f"Bearer {token}", "Content-Type": "application/json"},
    json=payload,
    timeout=30,
)
response.raise_for_status()
print(f"Port catalog entity upserted: {name}")
