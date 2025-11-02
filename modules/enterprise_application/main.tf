resource "azuread_application" "app" {
  for_each    = var.service_principals
  display_name = each.value
}

resource "azuread_service_principal" "sp" {
  for_each  = var.service_principals
  client_id = azuread_application.app[each.key].application_id

  depends_on = [azuread_application.app]
}
