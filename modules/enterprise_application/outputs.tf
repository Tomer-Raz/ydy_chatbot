output "service_principal_ids" {
  description = "IDs of created service principals"
  value       = { for k, v in azuread_service_principal.sp : k => v.id }
}

output "client_ids" {
  description = "Client IDs (application IDs) of service principals"
  value       = { for k, v in azuread_application.app : k => v.application_id }
}
