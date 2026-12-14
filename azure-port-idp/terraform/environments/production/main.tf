locals {
  tags = {
    application = "internal-developer-platform"
    environment = "production"
    managed_by  = "terraform"
    cost_centre = "platform-engineering"
  }
}

module "platform" {
  source = "../../modules/azure-foundation"

  resource_group_name = var.resource_group_name
  name = "idp-production"
  location = var.location
  aks_cluster_name = "aks-idp-production"

  vnet_cidr = "10.50.0.0/16"
  aks_subnet_cidr = "10.50.1.0/24"
  postgres_subnet_cidr = "10.50.2.0/24"
  pod_cidr = "10.60.0.0/16"
  service_cidr = "10.61.0.0/16"
  dns_service_ip = "10.61.0.10"

  private_cluster_enabled = true
  node_min_count = 3
  node_max_count = 12
  node_vm_size = "Standard_D8s_v5"

  acr_name = var.acr_name
  acr_sku = "Premium"
  acr_zone_redundancy = true
  acr_public_network_enabled = false

  postgres_server_name = var.postgres_server_name
  postgres_admin_username = var.postgres_admin_username
  postgres_admin_password = var.postgres_admin_password
  postgres_sku = "GP_Standard_D4s_v3"
  postgres_geo_backup_enabled = true
  postgres_backup_retention_days = 14

  servicebus_namespace_name = var.servicebus_namespace_name
  servicebus_sku = "Premium"

  create_public_dns_zone = var.create_public_dns_zone
  dns_zone_name = var.dns_zone_name
  private_dns_zone_name = var.private_dns_zone_name
  log_retention_days = 90
  tags = local.tags
}
