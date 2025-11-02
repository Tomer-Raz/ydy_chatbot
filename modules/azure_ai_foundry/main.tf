# AI Services multi-service account
resource "azapi_resource" "aifoundryexample" {
  for_each  = var.foundry_property
  type      = "Microsoft.CognitiveServices/accounts@2025-04-01-preview"
  name      = each.value.name
  location  = each.value.location
  parent_id = each.value.resource_group_id

  identity {
    type = "SystemAssigned"
  }

  body = {
    kind       = "AIServices"
    properties = {
      allowProjectManagement = true
      customSubDomainName   = each.value.customSubDomainName
    }
    sku = {
      name = each.value.sku
    }
  }
}

# Wait for AI Services account provisioning
resource "time_sleep" "wait_60_seconds" {
  depends_on      = [azapi_resource.aifoundryexample]
  create_duration = "60s"
}

# AI Foundry project (workspace for model deployment/management)
resource "azapi_resource" "foundry_project" {
  for_each  = var.foundry_project_property
  type      = "Microsoft.CognitiveServices/accounts/projects@2025-04-01-preview"
  name      = each.value.name
  location  = each.value.location
  # Use the first (and only) foundry account as parent for all projects
  parent_id = azapi_resource.aifoundryexample[keys(var.foundry_property)[0]].id

  identity {
    type = "SystemAssigned"
  }

  body = {
    properties = {
      description = "AI Foundry Project forproject-ppp"
      displayName = each.value.displayName
    }
  }
  depends_on = [time_sleep.wait_60_seconds]
}
