# Port guided labs

## Lab 1 — Model the software catalog
1. Export `PORT_CLIENT_ID` and `PORT_CLIENT_SECRET`.
2. Run `terraform -chdir=terraform/port init`.
3. Review `port_blueprint.team`, then `port_blueprint.service`.
4. Observe the required relation from Service to Team.
5. Plan and apply in a non-production Port organisation.
6. Open Port Data Model and verify the blueprints.

## Lab 2 — Add a sample service and scorecard
1. Inspect `port_entity.platform_team` and `port_entity.sample_service`.
2. Apply and verify the Service entity has an owning Team relation.
3. Inspect `port_scorecard.service_readiness`.
4. Evaluate the scorecard against the sample service.
5. Add documentation and CI evidence to improve its maturity.

## Lab 3 — Create the self-service action
1. Install the GitHub Ocean integration.
2. Create a Port self-service action using `self-service-actions.json`.
3. Add required inputs and restrict allowed GitHub organisation.
4. Configure GitHub workflow invocation for `port-scaffold-service.yml`.
5. Configure repository secrets and variables.
6. Run the action from Port and verify the repo is created.
7. Verify `scripts/port_upsert_service.py` registers the entity.

## Lab 4 — Provision and deploy
1. Create a Port workflow from the environment/deploy action contract.
2. Connect it to `port-environment-plan.yml` or `port-deploy-service.yml`.
3. Configure GCP Workload Identity Federation and protected GitHub Environments.
4. Verify Terraform plan, OPA checks and deployment status.
5. Ensure production requires approval.

## Lab 5 — Operations and governance
1. Install/enable Port integrations for GCP, Kubernetes, Datadog and Kubecost.
2. Map each service to owning team, runtime resources, deployment and cost data.
3. Configure scorecards for ownership, documentation, security and reliability.
4. Set Port RBAC roles and test a developer and platform-admin persona.
5. Trigger a controlled test incident and verify Rootly links it to the service.

## Acceptance evidence
- Port service and team blueprints exist.
- Service entities are related to owners.
- A developer can create a repo through Port.
- CI publishes a container to Artifact Registry.
- Deployment is gated by OPA and GitHub Environment controls.
- Port catalog reflects actual service/deployment state.
- Scorecards and ownership context are visible.
