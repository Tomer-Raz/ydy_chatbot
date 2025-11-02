output "storage_account_names" {
  value = {
    for k, v in azurerm_storage_account.storage : k => v.name
  }
}

output "storage_account_ids" {
  value = {
    for k, v in azurerm_storage_account.storage : k => v.id
  }
}

output "azurerm_storage_account" {
  description = "All attributes of azurerm_storage_account"
  value       = azurerm_storage_account.storage
}
