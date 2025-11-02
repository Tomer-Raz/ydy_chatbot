resource "azurerm_cognitive_account" "OpenAI" {
  for_each = var.openai_accounts

  name                  = each.value.name
  location              = each.value.location
  resource_group_name   = var.resource_group_name
  kind                  = each.value.kind
  sku_name              = each.value.sku_name
  custom_subdomain_name = each.value.custom_subdomain_name
  tags                  = each.value.tags
}
