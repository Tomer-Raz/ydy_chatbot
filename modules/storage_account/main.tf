resource "azurerm_storage_account" "storage" {
  for_each                        = var.storage_accounts
  name                            = each.value.name
  resource_group_name             = var.resource_group_name
  location                        = var.location
  account_tier                    = each.value.account_tier
  account_replication_type        = each.value.account_replication_type
  account_kind                    = each.value.account_kind
  public_network_access_enabled   = each.value.public_network_access_enabled
  shared_access_key_enabled       = false
  infrastructure_encryption_enabled = true
  allow_nested_items_to_be_public = each.value.allow_nested_items_to_be_public

  identity { type = "SystemAssigned" }

  network_rules {
    default_action = each.value.network_action
    bypass         = each.value.bypass
  }

  dynamic "static_website" {
    for_each = lookup(each.value, "static_website", null) != null ? [1] : []
    content {
      index_document     = lookup(each.value.static_website, "index_document", "")
      error_404_document = lookup(each.value.static_website, "error_404_document", "")
    }
  }

  lifecycle {
    ignore_changes = [tags, customer_managed_key]
  }
}

resource "azurerm_storage_container" "container" {
  for_each = { for c in local.containers_flat : c.key => c }

  name                  = each.value.container
  storage_account_name  = azurerm_storage_account.storage[each.value.sa_name].name
  container_access_type = each.value.access_type
  depends_on = [azurerm_storage_account.storage]
}

locals {
  files_to_upload = fileset("${path.module}/Files", "*")
}

resource "azurerm_storage_blob" "files" {
  for_each = { for file in local.files_to_upload : file => file }
  name                   = each.value
  storage_account_name   = azurerm_storage_account.storage["chatbot"].name
  storage_container_name = "netflix"
  type                   = "Block"
  source                 = "${path.module}/Files/${each.value}"
  depends_on = [azurerm_storage_container.container]
}
