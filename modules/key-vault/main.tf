data "azurerm_client_config" "current" {}

resource "azurerm_key_vault" "kv" {
  for_each = var.kv_details

  name                          = each.value.name
  tenant_id                     = data.azurerm_client_config.current.tenant_id
  resource_group_name           = var.resource_group_name
  location                      = var.location
  enabled_for_disk_encryption   = each.value.enabled_for_disk_encryption
  soft_delete_retention_days    = each.value.soft_delete_retention_days
  purge_protection_enabled      = each.value.purge_protection_enabled
  public_network_access_enabled = each.value.public_network_access_enabled
  enable_rbac_authorization     = each.value.enable_rbac_authorization
  sku_name                      = each.value.sku_name
  tags                          = each.value.tags
}

locals {
  kv_secrets_flat = flatten([
    for kv_key, kv in var.kv_details : [
      for s in lookup(kv, "secrets", []) : {
        kv_key       = kv_key
        name         = s.name
        value        = s.value
        content_type = lookup(s, "content_type", null)
      }
    ]
  ])
}

resource "azurerm_key_vault_secret" "secret" {
  for_each    = { for s in local.kv_secrets_flat : "${s.kv_key}/${s.name}" => s }
  name        = each.value.name
  value       = each.value.value
  key_vault_id = azurerm_key_vault.kv[each.value.kv_key].id
  content_type = each.value.content_type

  depends_on = [azurerm_key_vault.kv]
}