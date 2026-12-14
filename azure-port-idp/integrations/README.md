# SaaS and enterprise integrations (Port edition)

Port is the developer portal and context layer. Install/configure integrations from Port's Integrations page and manage selected catalog resources as code with the official `port-labs/port-labs` Terraform provider.

| Product | Integration pattern | Purpose |
|---|---|---|
| Port | Blueprints, entities, scorecards, self-service actions/workflows, GitHub Ocean and Azure/Kubernetes integrations | Portal, catalog, self-service, scorecards and developer workflows |
| Okta | SSO/OIDC and group-based Port role mapping | Identity and access management |
| HCP Vault | Workload authentication and secret retrieval | Secrets |
| Sourcegraph | Repository indexing/code intelligence | Code analysis |
| OPA | Conftest in CI and Gatekeeper admission | Policy control |
| Prisma Cloud | Azure subscription onboarding and AKS workload protection | Cloud/network security |
| SentinelOne | Vendor-supported GKE/node agent deployment | Security suite |
| Datadog | Agent, OTel Collector and Azure integration | Observability |
| Kubecost | Helm on AKS and Azure billing export | Cost allocation/chargebacks |
| Rootly | Cloud Monitoring/Datadog alert integration | Incident management |
| Cloud Monitoring | GKE metrics/logs and alert policies | Monitoring and logging |

## Port integration setup

1. Create a Port organisation and API credentials.
2. Install the Port GitHub Ocean integration; use the currently recommended Ocean integration rather than the legacy sunset integration.
3. Configure repository ingestion and ensure Port has the GitHub repository blueprint/data model.
4. Install Azure and Kubernetes integrations where available and map their data into service/resource blueprints.
5. Configure Okta SSO and Port team/role mapping.
6. Import or create blueprints and scorecards from `terraform/port`.
7. Create self-service actions/workflows using `platform/port/actions/self-service-actions.json` as the input/backend contract. The workflows dispatch the checked-in GitHub Actions.
8. Configure the GitHub App/integration to dispatch workflows and ensure the repository and workflow permissions are constrained.
9. Verify entities are created only after successful pipeline outcomes.

## Important distinction

Port is SaaS. The Port Terraform provider manages Port-side objects such as blueprints, entities, scorecards and actions; it does not provision AKS or replace AzureRM provider resources. The `terraform/environments/*` roots continue to provision Azure. Use separate Terraform state/workspaces for Azure infrastructure and Port configuration.
