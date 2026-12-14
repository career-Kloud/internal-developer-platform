output "resource_group_name" { value = azurerm_resource_group.platform.name }
output "vnet_id" { value = azurerm_virtual_network.platform.id }
output "aks_cluster_name" { value = azurerm_kubernetes_cluster.platform.name }
output "aks_cluster_id" { value = azurerm_kubernetes_cluster.platform.id }
output "acr_login_server" { value = azurerm_container_registry.platform.login_server }
output "acr_id" { value = azurerm_container_registry.platform.id }
output "postgres_fqdn" { value = azurerm_postgresql_flexible_server.platform.fqdn }
output "servicebus_namespace_id" { value = azurerm_servicebus_namespace.platform.id }
output "servicebus_topic_id" { value = azurerm_servicebus_topic.platform_events.id }
output "log_analytics_workspace_id" { value = azurerm_log_analytics_workspace.platform.id }
output "application_insights_connection_string" {
  value = azurerm_application_insights.platform.connection_string
  sensitive = true
}
output "aks_oidc_issuer_url" { value = azurerm_kubernetes_cluster.platform.oidc_issuer_url }
output "aks_kubelet_identity_object_id" { value = azurerm_kubernetes_cluster.platform.kubelet_identity[0].object_id }
