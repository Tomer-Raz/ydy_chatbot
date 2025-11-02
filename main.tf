module "resource_group" {
  source   = "./modules/resource_group"
  name     = local.resource_group_config.name
  location = local.resource_group_config.location
  tags     = lookup(local.resource_group_config, "tags", {})
}

module "enterprise_application" {
  source             = "./modules/enterprise_application"
  service_principals = local.enterprise_application_config.service_principals
}

module "container_group" {
  source              = "./modules/container_group"
  resource_group_name = var.resource_group_name
  location            = var.location
  container_groups    = local.container_group_config.container_groups
  depends_on          = [module.resource_group]
}

module "container_registry" {
  source               = "./modules/container_registry"
  resource_group_name  = var.resource_group_name
  location             = var.location
  container_registries = local.container_registry_config.container_registries
  depends_on           = [module.resource_group]
}

module "azure_ai_search" {
  source              = "./modules/azure_ai_search"
  search_services     = local.azure_ai_search_config.search_services
  resource_group_name = var.resource_group_name
  depends_on          = [module.resource_group]
}

module "role_assingment_source" {
  source     = "./modules/role_assignment"
  azure_rbac = local.role_assingment_source
  depends_on = [module.resource_group, module.foundry]
}

module "storage_account" {
  source              = "./modules/storage_account"
  resource_group_name = var.resource_group_name
  location            = local.storage_accounts_config.location
  storage_accounts    = local.storage_accounts_config.storage_accounts
  depends_on          = [module.resource_group, module.role_assingment_source]
}

module "key_vault" {
  source              = "./modules/key-vault"
  resource_group_name = var.resource_group_name
  location            = var.location
  kv_details          = local.key_vault_config.kv_details
  depends_on          = [module.resource_group]
}

module "log_analytics_workspaces" {
  source              = "./modules/log-analytics-workspace"
  workspaces          = local.log_analytics_workspace_config.workspaces
  resource_group_name = var.resource_group_name
  location            = var.location
  depends_on          = [module.resource_group]
}

module "managed_identity" {
  source              = "./modules/managed-identity"
  identities          = local.managed_identity_config.identities
  resource_group_name = var.resource_group_name
  location            = var.location
  depends_on          = [module.resource_group]
}

module "foundry" {
  source                   = "./modules/azure_ai_foundry"
  foundry_property         = local.azure_ai_foundry_config.foundry_property
  foundry_project_property = local.azure_ai_foundry_config.foundry_project_property
  resource_group_name      = var.resource_group_name
  depends_on               = [module.resource_group]
}

module "azure_openai" {
  source              = "./modules/azure_openai"
  openai_accounts     = local.azure_openai_config.openai_accounts
  resource_group_name = var.resource_group_name
  depends_on          = [module.resource_group]
}
