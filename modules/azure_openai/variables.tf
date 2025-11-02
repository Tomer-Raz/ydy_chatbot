variable "openai_accounts" {
  description = "Map of Azure OpenAI (Cognitive Account) definitions"
  type = map(object({
    name                  = string
    location              = string
    kind                  = string
    sku_name              = string
    custom_subdomain_name = string
    tags = optional(map(string))
  }))
}

variable "resource_group_name" {
  type = string
}