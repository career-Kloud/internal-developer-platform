variable "subscription_id" { type = string }
variable "resource_group_name" { type = string }
variable "location" {
  type = string
  default = "uksouth"
}
variable "acr_name" { type = string, description = "Globally unique lowercase alphanumeric ACR name, 5-50 chars." }
variable "postgres_server_name" {
  type = string
  description = "Globally unique PostgreSQL server name."
}
variable "postgres_admin_username" { type = string }
variable "postgres_admin_password" {
  type = string
  sensitive = true
}
variable "servicebus_namespace_name" {
  type = string
  description = "Globally unique Service Bus namespace name."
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
