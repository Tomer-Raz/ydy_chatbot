variable "workspaces" {
  description = "Map of Log Analytics Workspaces to create"
  type = map(any)
}

variable "resource_group_name" {
  type = string
}

variable "location" {
  type = string
}