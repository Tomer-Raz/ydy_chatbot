resource "azurerm_container_group" "aci" {
  for_each            = var.container_groups
  name                = each.value.name
  location            = var.location
  resource_group_name = var.resource_group_name
  os_type             = each.value.os_type
  ip_address_type     = each.value.ip_address_type
  dns_name_label      = each.value.dns_name_label
  restart_policy      = each.value.restart_policy

  identity {
    type = "UserAssigned"
    identity_ids = ["/subscriptions/097f24e6-7d2c-439a-b79e-1029c5ed0fa0/resourceGroups/chatbot_tomer_tutorial/providers/Microsoft.ManagedIdentity/userAssignedIdentities/tomer-identity"]
  }

  image_registry_credential {
    username = "acrchatbottomer"
    password = "nqyam4MXc/VlEh0/fVPc52mpgw22rf+9UdgU1delUH+ACRAgy+P8"
    server   = "acrchatbottomer.azurecr.io"
  }

  diagnostics {
    log_analytics {
      workspace_id = "ffdcf7ba-7aae-4bfe-aeab-71ce6dd53514"
      workspace_key = "OsMaYMvtomraa2ebqCG7j/aUIDziIBXSkbqW3BlI1oTwBh+z1DUIPFWv/fTkHBxk0xJ1jK0UWTKY8X4WGV9I3w=="
    }
  }

  container {
    name   = each.value.container_name
    image  = each.value.image
    cpu    = each.value.cpu
    memory = each.value.memory

    dynamic "ports" {
      for_each = each.value.ports
      content {
        port     = ports.value.port
        protocol = lookup(ports.value, "protocol", "TCP")
      }
    }

    environment_variables        = lookup(each.value, "environment_variables", null)
    secure_environment_variables = lookup(each.value, "secure_environment_variables", null)
  }
}


