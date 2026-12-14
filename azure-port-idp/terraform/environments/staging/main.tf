locals {
  tags = {
    application = "internal-developer-platform"
    environment = "staging"
    managed_by  = "terraform"
    cost_centre = "platform-engineering"
  }
}

module "platform" {
  source = "../../modules/azure-foundation"

  resource_group_name = var.resource_group_name
  name = "idp-staging"
  location = var.location
  aks_cluster_name = "aks-idp-staging"

  vnet_cidr = "10.30.0.0/16"
  aks_subnet_cidr = "10.30.1.0/24"
  postgres_subnet_cidr = "10.30.2.0/24"
  pod_cidr = "10.40.0.0/16"
  service_cidr = "10.41.0.0/16"
  dns_service_ip = "10.41.0.10"

  private_cluster_enabled = true
  node_min_count = 2
  node_max_count = 5
  node_vm_size = "Standard_D4s_v5"

  acr_name = var.acr_name
  acr_sku = "Premium"
  acr_zone_redundancy = false
  acr_public_network_enabled = false

  postgres_server_name = var.postgres_server_name
  postgres_admin_username = var.postgres_admin_username
  postgres_admin_password = var.postgres_admin_password
  postgres_sku = "GP_Standard_D2s_v3"
  postgres_geo_backup_enabled = false
  postgres_backup_retention_days = 7

  servicebus_namespace_name = var.servicebus_namespace_name
  servicebus_sku = "Standard"

  create_public_dns_zone = var.create_public_dns_zone
  dns_zone_name = var.dns_zone_name
  private_dns_zone_name = var.private_dns_zone_name
  log_retention_days = 30
  tags = local.tags
}
