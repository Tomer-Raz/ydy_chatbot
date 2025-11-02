output "ids" {
  description = "IDs of created container registries"
  value       = { for k, v in azurerm_container_registry.acr : k => v.id }
}

output "login_servers" {
  description = "Login servers (FQDNs) of container registries"
  value       = { for k, v in azurerm_container_registry.acr : k => v.login_server }
}

output "admin_usernames" {
  description = "Admin usernames of container registries (if admin_enabled)"
  value       = { for k, v in azurerm_container_registry.acr : k => v.admin_username }
}

