resource "azurerm_user_assigned_identity" "identity" {
  for_each = var.identities

  name                = each.value.name
  resource_group_name = var.resource_group_name
  location            = var.location
}
