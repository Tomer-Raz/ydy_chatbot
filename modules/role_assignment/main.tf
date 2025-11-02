resource "azurerm_role_assignment" "this" {
  for_each = {
    for p in var.azure_rbac :
    "${p.key}-${p.role}-${p.scope}" => p
    if p.key != null && p.scope != null
  }

  scope                = each.value.scope
  role_definition_name = each.value.role
  principal_id         = each.value.principal_id
}
