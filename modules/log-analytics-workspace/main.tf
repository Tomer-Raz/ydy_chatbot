resource "azurerm_log_analytics_workspace" "law" {
  for_each = var.workspaces

  name                       = each.value.name
  location                   = var.location
  resource_group_name        = var.resource_group_name
  sku                        = each.value.sku
  retention_in_days          = each.value.retention_in_days
  internet_ingestion_enabled = each.value.internet_ingestion_enabled
  internet_query_enabled     = each.value.internet_query_enabled
}
