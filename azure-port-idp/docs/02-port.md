# 2. Port: developer portal, catalog and self-service

Port is the developer portal in this edition. It replaces Backstage and provides a software catalog (blueprints/entities/relations), self-service actions and workflows, scorecards, dashboards, RBAC and integrations.

## Core concepts

- Blueprint: schema for a type of entity, such as Service, Team, Environment or Deployment.
- Entity: a concrete instance, such as `orders-api`.
- Relation: connects entities, such as Service → owning Team or Deployment → Environment.
- Self-service action/workflow: developer-facing form that invokes a backend workflow.
- Scorecard: evaluates service maturity and standards.
- Integration: ingests or sends data to tools such as GitHub, Azure, Kubernetes, Datadog and Kubecost.

## Terraform provider

The official provider is `port-labs/port-labs` (v2.x). Credentials are supplied using `PORT_CLIENT_ID` and `PORT_CLIENT_SECRET`. Never commit them.

```bash
export PORT_CLIENT_ID="..."
export PORT_CLIENT_SECRET="..."
cd terraform/port
terraform init
terraform fmt -recursive
terraform validate
terraform plan
```

The provider code defines Team, Service, Environment and Deployment blueprints, a sample service entity and a production-readiness scorecard. Read `terraform/port/main.tf` line by line: blueprint schemas define property types; relations link service to team and deployment to service/environment; entity resources create sample catalog records; scorecards evaluate catalog properties.

## Configure Port integrations

1. Install GitHub Ocean integration and grant minimum repository access.
2. Configure Azure/Kubernetes integrations and map discovered resources to catalog entities.
3. Configure Okta for SSO and group mapping.
4. Configure Datadog, Kubecost and Rootly integrations to link telemetry, cost and incidents to service ownership.
5. Review all integration mappings and avoid duplicate entity creation.

## Self-service actions

The JSON in `platform/port/actions/self-service-actions.json` is the design contract for:
- Create a new service.
- Request a development environment.
- Deploy a service.

Create these workflows in Port's Self-service/Workflows UI or through the supported Port API/Terraform resources. Connect the GitHub workflow invocation method to the corresponding workflow file in `pipelines/`.

For a new service, Port presents the form, invokes the GitHub workflow, and then the workflow creates a repository from the golden-path template and upserts the service entity into Port only after repository creation succeeds.

## Scorecards

`platform/port/scorecards/service-production-readiness.json` describes the intended maturity checks. The Terraform `port_scorecard` resource is the executable scorecard definition. Treat the JSON as a readable design/export artifact.

## RBAC and guardrails

Use Port teams/roles to limit who can view or execute actions. Production deployment should require a protected GitHub Environment approval and policy checks. Do not give Port or GitHub workflows broad project Owner access.

## Documentation

- https://docs.port.io/
- https://docs.port.io/build-your-software-catalog/
- https://docs.port.io/actions-and-automations/
- https://docs.port.io/governance/scorecards/
- https://docs.port.io/integrations/
