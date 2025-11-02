resource "azurerm_search_service" "search" {
  for_each = var.search_services

  name                = each.value.name
  location            = each.value.location
  resource_group_name = var.resource_group_name
  sku                 = each.value.sku
  semantic_search_sku = each.value.semantic_search_sku
  partition_count     = each.value.partition_count
  replica_count       = each.value.replica_count
  hosting_mode        = each.value.hosting_mode
  tags                = each.value.tags

  identity {
    type = "SystemAssigned"
  }
}
