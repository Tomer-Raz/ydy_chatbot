output "user_identities" {
  description = "All attributes of the user identities"
  value       = { for k, v in azurerm_user_assigned_identity.identity : k => v }
}

output "idenity_id" {
  value = {
    for user_id in azurerm_user_assigned_identity.identity :
    user_id.name => user_id.id
  }
}
