variable "resource_group_name" {
  description = "Name of the resource group"
  type        = string
}

variable "location" {
  description = "Azure location"
  type        = string
}

variable "kv_details" {
  description = "The Key Vault configuration"
  type = map(object({
    name                          = string
    enabled_for_disk_encryption   = bool
    soft_delete_retention_days    = number
    purge_protection_enabled      = bool
    public_network_access_enabled = bool
    enable_rbac_authorization     = bool
    sku_name                      = string
    tags                          = optional(map(string))
    bypass                        = string
    secrets                       = optional(list(object({
      name          = string
      value         = string
      content_type  = optional(string)
    })))
  }))
}
