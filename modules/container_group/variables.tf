variable "resource_group_name" {
  type        = string
  description = "The name of the resource group"
}

variable "location" {
  type        = string
  description = "The Azure region where the resources will be created"
}

variable "container_groups" {
  description = "Map of container groups and their configuration"
  type = map(object({
    name             = string
    os_type          = string
    ip_address_type  = string              # "Public" or "Private"
    dns_name_label   = optional(string)    # required for Public IP if you want FQDN
    restart_policy   = optional(string)    # Always, Never, OnFailure

    container_name   = string
    image            = string
    cpu              = number
    memory           = number
    ports            = list(object({
      port     = number
      protocol = optional(string)          # defaults to TCP
    }))
    environment_variables        = optional(map(string))
    secure_environment_variables = optional(map(string))
  }))
}


