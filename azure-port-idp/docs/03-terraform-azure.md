# 3. Terraform on Microsoft Azure

## Core concepts

Terraform uses the AzureRM provider to manage Azure Resource Manager resources. The project uses:
- Provider: `hashicorp/azurerm` (4.x).
- Module: reusable Azure platform foundation.
- Environment roots: dev, staging and production.
- Remote state: Azure Storage backend with Entra ID authentication.
- OIDC: GitHub Actions federates to Microsoft Entra ID without long-lived client secrets.

## Infrastructure walkthrough

`terraform/modules/azure-foundation/main.tf` provisions:
1. Resource group and VNet.
2. AKS and PostgreSQL delegated subnets.
3. NSG attachment and NAT Gateway for controlled outbound.
4. Log Analytics workspace and Application Insights.
5. User-assigned AKS identity and scoped network permissions.
6. Private AKS cluster, Azure CNI Overlay, Workload Identity, OIDC issuer, Azure Policy and Key Vault Secrets Provider.
7. ACR with admin account disabled.
8. AKS kubelet identity receives `AcrPull`.
9. Azure Database for PostgreSQL Flexible Server with VNet injection, private DNS, backups and a database.
10. Service Bus namespace, topic and subscription.
11. Optional public Azure DNS zone and private DNS zone.

## Why PostgreSQL uses delegated subnet/private DNS

Azure Database for PostgreSQL Flexible Server supports private access through VNet integration. The delegated subnet must be dedicated to PostgreSQL Flexible Server, and the private DNS zone enables name resolution from the linked VNet. See Microsoft guidance: https://learn.microsoft.com/azure/postgresql/network/concepts-networking-private

## Remote state setup

Create a dedicated Storage Account and blob container before Terraform initialization. Enable blob versioning, soft delete, private access and restricted RBAC. Grant the pipeline identity `Storage Blob Data Contributor` on the state container (or a narrower supported scope).

Example backend file:
```hcl
resource_group_name  = "rg-tfstate-dev"
storage_account_name = "REPLACE_STORAGE_ACCOUNT"
container_name       = "tfstate"
key                  = "port-idp/dev.tfstate"
use_azuread_auth     = true
```

Initialize:
```bash
terraform init -backend-config=backend.hcl
```

## Guided lab

1. Install Azure CLI and Terraform.
2. Sign in with `az login` and select the subscription.
3. Create the remote-state storage account/container.
4. Copy `terraform.tfvars.example` and `backend.hcl.example` for dev.
5. Supply PostgreSQL password securely via `TF_VAR_postgres_admin_password`.
6. Run `terraform fmt -recursive`, `terraform init`, `terraform validate`, `terraform plan`.
7. Review the plan for resource group, VNet, NAT, AKS, ACR, PostgreSQL, Service Bus and DNS.
8. Apply dev and verify AKS.
9. Repeat in isolated staging and production subscriptions/resource groups and state keys.

## Production controls

Use private AKS API endpoint, private ACR connectivity, Azure Firewall/UDR, Private Endpoints where supported, Defender for Cloud, Azure Policy, diagnostic settings, Key Vault, managed identities, zone-aware node pools, PostgreSQL HA and geo-backups, workload-specific RBAC, and a tested restore/DR plan. The sample is a foundation and does not claim all enterprise landing-zone controls are included.
