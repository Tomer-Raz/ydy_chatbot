variable "azure_rbac" {
  type = list(object({
    key          = string
    role         = string
    principal_id = string
    scope        = string
  }))
}
