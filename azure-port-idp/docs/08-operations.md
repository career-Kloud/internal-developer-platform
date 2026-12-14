# 8. Operations, reliability and cost

## Example SLOs

- 99.9% monthly availability for the developer portal.
- 95% of reference API requests below 300 ms.
- 99% of deployments complete without manual recovery.
- Port software template success rate above 98%.

Targets must be confirmed with service owners and measured from real telemetry.

## Incident runbook: GKE workload unavailable

1. Check Port service entity and ownership.
2. Inspect Argo/GitOps or deployment status.
3. `kubectl get pods -n <namespace>`.
4. `kubectl describe pod` and inspect events.
5. Inspect logs and traces in Datadog/Cloud Logging.
6. Check node capacity, image pull and Secret access.
7. Roll back by reverting the GitOps change.
8. Record timeline, customer impact and corrective actions in Rootly.

## Cost controls

- Apply labels for environment, owner, product and cost centre.
- Use Kubecost allocation by namespace and workload.
- Configure GKE autoscaling and resource requests/limits.
- Set Azure Database for PostgreSQL right-sized SKUs and backup retention.
- Set budgets and alerts per Azure subscription/resource group.
- Review NAT, egress, logs, metrics retention and idle resources.
- Use dev teardown schedules where appropriate.

## Recovery

Define RPO/RTO for Azure Database for PostgreSQL, Port configuration, GitHub repositories, Azure Container Registry, Vault and observability. Test restore procedures. Terraform state versioning alone is not a disaster recovery plan.
