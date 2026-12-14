# 4. Azure Resource Plane: AKS, PostgreSQL, DNS and Service Bus

## AKS

Azure Kubernetes Service is the compute plane. The module configures a private cluster option, Azure CNI Overlay, autoscaling node pool, managed identity, OIDC issuer, Workload Identity, Azure Policy, Log Analytics and Key Vault Secrets Provider.

Connect:
```bash
az aks get-credentials --resource-group rg-idp-dev-uksouth --name aks-idp-dev
kubectl get nodes
kubectl get namespaces
```

## Azure Database for PostgreSQL Flexible Server

The database uses private VNet integration and a dedicated delegated subnet. A private DNS zone is linked to the VNet. Backups and point-in-time recovery settings are configured through the managed database service. Production should use high availability and geo-redundant backup based on RPO/RTO.

The example sets an administrator password as a sensitive Terraform input. Sensitive values can still enter Terraform state; use a secure backend and consider a controlled secret/bootstrap process. Do not commit tfvars containing passwords.

## Azure DNS

Azure DNS provides authoritative public DNS zones. Azure Private DNS provides internal name resolution. Delegate public domains at the registrar and create records only after ingress endpoints and certificates are ready.

## Azure Service Bus

Service Bus replaces Pub/Sub for platform events. The sample creates a namespace, topic and subscription. Example events include `service.created`, `image.published`, `deployment.requested`, `deployment.succeeded` and `deployment.failed`.

Use managed identity and Azure RBAC for workload access. Disable local authentication where supported and use private networking for production.
