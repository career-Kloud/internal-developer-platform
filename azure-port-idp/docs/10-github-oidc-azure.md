# 10. GitHub Actions to Azure using OIDC

The pipeline uses `azure/login@v2` with GitHub's OIDC token. No client secret is stored in GitHub.

## Microsoft Entra setup

1. Create an app registration or user-assigned managed identity intended for GitHub Actions.
2. Create a federated identity credential with issuer `https://token.actions.githubusercontent.com`.
3. Match the subject to the exact GitHub repository and environment, for example `repo:ORG/REPO:environment:dev`.
4. Set audience to `api://AzureADTokenExchange`.
5. Create a service principal if using an app registration.
6. Grant least-privilege Azure roles at the required scope.

Typical roles (scope carefully):
- Terraform provisioning: Contributor on the dedicated environment resource group plus User Access Administrator only if Terraform must create role assignments. Prefer pre-created role assignments to avoid broad role grant.
- ACR push: AcrPush scoped to the target registry.
- AKS deploy: Azure Kubernetes Service Cluster User Role to fetch user credentials plus Kubernetes RBAC namespace-scoped deployment permissions.
- State: Storage Blob Data Contributor scoped to the Terraform state container.

## GitHub configuration

Secrets:
- `AZURE_CLIENT_ID`
- `AZURE_TENANT_ID`
- `AZURE_SUBSCRIPTION_ID`

Variables:
- `AZURE_RESOURCE_GROUP`
- `AKS_CLUSTER_NAME`
- `ACR_NAME`
- `ACR_LOGIN_SERVER`

Create protected GitHub Environments named `dev`, `staging`, and `production`. Require reviewers for production. Keep the federated credential subject aligned with the GitHub Environment.

## Verify

Run a workflow and confirm `az account show` identifies the expected subscription and tenant. Review Entra sign-in logs and Azure Activity Log to confirm the federated identity and role scope.
