variable "resource_group_name" {
  type        = string
  description = "The name of the resource group"
}

variable "location" {
  type        = string
  description = "The Azure region where the resources will be created"
}

variable "container_registries" {
  description = "Map of container registries and their configuration"
  type = map(object({
    name                         = string
    sku                          = string                    # Basic, Standard, Premium
    admin_enabled                = optional(bool)            # default false
    public_network_access_enabled = optional(bool)           # default true
    anonymous_pull_enabled       = optional(bool)           # default false
    zone_redundancy_enabled      = optional(bool)           # default false (Premium only)
    export_policy_enabled         = optional(bool)           # default true
    network_rule_bypass_option    = optional(string)        # AzureServices, None
    tags                          = optional(map(string))
  }))
}

