output "foundry_account_id" {
  value = azapi_resource.aifoundryexample[keys(var.foundry_property)[0]].id
  description = "The resource ID of the AI Foundry account."
}

output "foundry_project_ids" {
  value = { for k, v in azapi_resource.foundry_project : k => v.id }
  description = "A map of foundry project keys to their resource IDs."
}
