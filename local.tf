locals {
  resource_group_config          = jsondecode(file("${path.module}/configurations/resource_group.json"))
  container_group_config         = jsondecode(file("${path.module}/configurations/container_group.json"))
  container_registry_config      = jsondecode(file("${path.module}/configurations/container_registry.json"))
  enterprise_application_config  = jsondecode(file("${path.module}/configurations/enterprise_application.json"))
  azure_ai_search_config         = jsondecode(file("${path.module}/configurations/azure_ai_search.json"))
  azure_ai_foundry_config        = jsondecode(file("${path.module}/configurations/azure_ai_foundry.json"))
  storage_accounts_config        = jsondecode(file("${path.module}/configurations/storage_account.json"))
  role_assingment_source         = jsondecode(file("${path.module}/configurations/role_assingment_source.json"))
  key_vault_config               = jsondecode(file("${path.module}/configurations/key_vault.json"))
  log_analytics_workspace_config = jsondecode(file("${path.module}/configurations/log_analytics.json"))
  managed_identity_config        = jsondecode(file("${path.module}/configurations/managed_identity.json"))
  azure_openai_config            = jsondecode(file("${path.module}/configurations/azure_openai.json"))
}
