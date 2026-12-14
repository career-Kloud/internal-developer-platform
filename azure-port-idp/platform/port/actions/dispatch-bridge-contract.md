# Port action dispatch bridge

The Terraform `port_action.scaffold_service` resource invokes an HTTPS webhook. That endpoint is intentionally an explicit integration boundary: it must authenticate Port's request, validate the payload and dispatch the GitHub Actions workflow using a GitHub App installation token.

Recommended implementation:
- Host a small Cloud Run service behind HTTPS.
- Verify an HMAC/signature or use a private authenticated ingress supported by your Port configuration.
- Validate `service_name` against the strict repository-name pattern.
- Allow only the configured GitHub organisation and approved template repository.
- Dispatch `port-scaffold-service.yml` using the GitHub Actions workflow dispatch API.
- Return a correlation/run identifier; do not return credentials.
- Log Port run ID, GitHub run ID and actor for audit.

The endpoint is not included as a fake working URL. Set `port_action_webhook_url` to the deployed bridge URL before applying Port Terraform. The bridge should use Secret Manager or HCP Vault for the GitHub App private key and must not accept arbitrary workflow names, repositories or branches from the caller.
