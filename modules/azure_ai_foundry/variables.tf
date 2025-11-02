variable "foundry_property" {
  description = "Map of Azure AI Foundry Service definitions"
  type = map(object({
    name                = string
    location            = string
    resource_group_id   = string
    customSubDomainName = string
    sku                 = string
  }))
}

variable "foundry_project_property" {
  type = map(object({
    name        = string
    location    = string
    displayName = string
  }))
}

variable "resource_group_name" {
  type = string
}
