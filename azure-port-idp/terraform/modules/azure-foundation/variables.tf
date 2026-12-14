variable "resource_group_name" { type = string }
variable "name" { type = string }
variable "location" { type = string }
variable "aks_cluster_name" { type = string }
variable "vnet_cidr" { type = string }
variable "aks_subnet_cidr" { type = string }
variable "postgres_subnet_cidr" { type = string }
variable "pod_cidr" { type = string }
variable "service_cidr" { type = string }
variable "dns_service_ip" { type = string }
variable "kubernetes_version" {
  type = string
  default = null
}
variable "private_cluster_enabled" {
  type = bool
  default = true
}
variable "aks_sku_tier" {
  type = string
  default = "Standard"
}
variable "node_vm_size" {
  type = string
  default = "Standard_D4s_v5"
}
variable "node_min_count" {
  type = number
  default = 2
}
variable "node_max_count" {
  type = number
  default = 5
}
variable "availability_zones" {
  type    = list(string)
  default = ["1", "2", "3"]
}
variable "acr_name" { type = string }
variable "acr_sku" {
  type = string
  default = "Premium"
}
variable "acr_zone_redundancy" {
  type = bool
  default = true
}
variable "acr_public_network_enabled" {
  type = bool
  default = false
}
variable "postgres_server_name" { type = string }
variable "postgres_admin_username" { type = string }
variable "postgres_admin_password" {
  type = string
  sensitive = true
}
variable "postgres_version" {
  type = string
  default = "16"
}
variable "postgres_sku" {
  type = string
  default = "GP_Standard_D2s_v3"
}
variable "postgres_storage_mb" {
  type = number
  default = 32768
}
variable "postgres_backup_retention_days" {
  type = number
  default = 7
}
variable "postgres_geo_backup_enabled" {
  type = bool
  default = false
}
variable "postgres_zone" {
  type = string
  default = "1"
}
variable "postgres_database_name" {
  type = string
  default = "portplatform"
}
variable "servicebus_namespace_name" { type = string }
variable "servicebus_sku" {
  type = string
  default = "Standard"
}
variable "create_public_dns_zone" {
  type = bool
  default = false
}
variable "dns_zone_name" {
  type = string
  default = "example.com"
}
variable "private_dns_zone_name" {
  type = string
  default = "internal.platform.local"
}
variable "log_retention_days" {
  type = number
  default = 30
}
variable "tags" {
  type    = map(string)
  default = {}
}
