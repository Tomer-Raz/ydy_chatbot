output "ids" {
  description = "IDs of created container groups"
  value       = { for k, v in azurerm_container_group.aci : k => v.id }
}

output "fqdns" {
  description = "FQDNs of container groups (if Public and DNS set)"
  value       = { for k, v in azurerm_container_group.aci : k => v.fqdn }
}


