resource "azurerm_container_registry" "acr" {
  for_each = var.container_registries

  name                          = each.value.name
  resource_group_name           = var.resource_group_name
  location                      = var.location
  sku                           = each.value.sku
  admin_enabled                 = each.value.admin_enabled
  public_network_access_enabled = each.value.public_network_access_enabled
  anonymous_pull_enabled        = each.value.anonymous_pull_enabled
  zone_redundancy_enabled       = each.value.zone_redundancy_enabled
  export_policy_enabled         = each.value.export_policy_enabled
  network_rule_bypass_option    = each.value.network_rule_bypass_option
  tags                          = each.value.tags
}

