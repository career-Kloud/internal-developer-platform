# Azure Internal Developer Platform with Port

Reference implementation based on the supplied architecture image. Port is the developer portal; Microsoft Azure is the cloud resource plane. Terraform provisions Azure; GitHub Actions builds and deploys; AKS runs workloads.

## Architecture mapping

| Plane | Component | Product |
|---|---|---|
| Developer/control | IDE/CDE | Visual Studio Code |
| Developer/control | AI coding agent | Claude Code |
| Developer/control | Developer portal | Port |
| Developer/control | CLI | hctl (as labelled in source diagram; confirm vendor before installing) |
| Developer/control | Version control | GitHub |
| Integration/delivery | CI/CD | GitHub Actions |
| Integration/delivery | Registry | Azure Container Registry |
| Integration/delivery | Orchestration | Port + GitHub Actions + Terraform + Helm/GitOps |
| Resource | Compute | Azure Kubernetes Service |
| Resource | Data | Azure Database for PostgreSQL Flexible Server |
| Resource | Networking | Azure DNS and Azure Private DNS |
| Resource | Services | Azure Service Bus |
| Observability | Monitoring/logging | Azure Monitor |
| Observability | Observability | Datadog |
| Observability | Cost/chargebacks | Kubecost |
| Observability | Incident management | Rootly |
| Security | Code analysis | Sourcegraph |
| Security | Secrets | HCP Vault |
| Security | Identity management | Okta |
| Security | Policy control | OPA |
| Security | Network/cloud security | Prisma Cloud |
| Security | Security suite | SentinelOne |

## Included code

- Terraform Azure foundation module and dev/staging/production roots.
- VNet, AKS, NAT Gateway, Log Analytics, Application Insights, ACR, PostgreSQL Flexible Server, Service Bus and DNS.
- Port blueprints, entities, relations, scorecard and self-service action contracts.
- GitHub Actions CI, Terraform validation, Port environment/deployment workflows.
- Python FastAPI sample service, tests, Dockerfile and Helm chart.
- OPA policy example and OpenTelemetry Collector configuration.
- Integration guidance for all named SaaS products.
- Guided 10-week learning programme and operational documentation.

## Prerequisites

- Azure subscription with permission to create resource groups, VNets, AKS, ACR, PostgreSQL, Service Bus, DNS and role assignments.
- Azure CLI, Terraform 1.9+, kubectl, Helm 3, Docker/Podman and Git.
- GitHub organisation and repository.
- Port tenant and API credentials.
- Entra application/service principal with GitHub OIDC federated credential for CI.
- HCP Vault, Okta, Datadog, Kubecost, Rootly, Sourcegraph, Prisma Cloud and SentinelOne tenant access as needed.

## Azure authentication

```bash
az login
az account set --subscription "<SUBSCRIPTION_ID>"
az account show
```

For local Terraform, use Azure CLI authentication. For CI, use GitHub OIDC with `azure/login@v2`; do not store client secrets in GitHub.

## Terraform remote state

Create an Azure Storage Account and blob container in a dedicated state resource group before initializing Terraform. Enable versioning, soft delete, private access and restricted RBAC. Grant the pipeline identity the required blob data role.

Copy `terraform/environments/dev/backend.hcl.example` to `backend.hcl`, fill the storage account, then:
```bash
cd terraform/environments/dev
terraform init -backend-config=backend.hcl
terraform fmt -recursive
terraform validate
terraform plan
terraform apply
```

Set `TF_VAR_postgres_admin_password` securely. Do not commit a real password in `terraform.tfvars`.

Repeat with separate state keys and preferably separate subscriptions for staging and production.

## Verify AKS and ACR

```bash
az aks get-credentials --resource-group rg-idp-dev-uksouth --name aks-idp-dev
kubectl get nodes
az acr show --name <ACR_NAME> --query loginServer -o tsv
```

AKS kubelet identity receives `AcrPull`; the ACR admin account is disabled.

## Port setup

Port is SaaS and is not deployed to AKS. Configure `PORT_CLIENT_ID` and `PORT_CLIENT_SECRET`, then run:
```bash
cd terraform/port
terraform init
terraform fmt -recursive
terraform validate
terraform plan
terraform apply
```

Configure Port integrations, team RBAC and self-service workflows. The included webhook action requires a controlled HTTPS dispatch bridge; its contract is in `platform/port/actions/dispatch-bridge-contract.md`.

## External integration boundaries

Port, Okta, HCP Vault, Sourcegraph, OPA, Prisma Cloud, SentinelOne, Datadog, Kubecost and Rootly require tenant-specific configuration and credentials. Terraform for Azure does not automatically install or configure every SaaS product. Their integration patterns and checkpoints are documented in `integrations/README.md`.

## Production considerations

This is an engineering reference foundation, not a turnkey production landing zone. Before production, implement approved hub-spoke networking, Azure Firewall/UDRs, private endpoints for ACR and other services, Defender for Cloud, Key Vault, PIM, policy initiatives, diagnostic settings, backup/restore tests, AKS maintenance/upgrade strategy, HA PostgreSQL, geo-backups, and DR procedures.

## Teardown

For development only, inspect `terraform plan -destroy` before `terraform destroy`. Never destroy production resources as routine cleanup.
