variable "identities" {
  description = "Map of user identities to create"
  type = map(object({
    name                = string
    resource_group_name = string
    location            = string
  }))
}

variable "resource_group_name" {
  type = string
}

variable "location" {
  type = string
}
