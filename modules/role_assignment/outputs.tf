output "role_assignments" {
  description = "All role assignments"
  value       = { for k, ra in azurerm_role_assignment.this : k => ra }
}
