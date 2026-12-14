output "resource_group_name" { value = module.platform.resource_group_name }
output "aks_cluster_name" { value = module.platform.aks_cluster_name }
output "acr_login_server" { value = module.platform.acr_login_server }
output "postgres_fqdn" { value = module.platform.postgres_fqdn }
output "servicebus_topic_id" { value = module.platform.servicebus_topic_id }
output "aks_oidc_issuer_url" { value = module.platform.aks_oidc_issuer_url }
