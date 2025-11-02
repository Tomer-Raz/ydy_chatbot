variable "search_services" {
  description = "Map of Azure AI Search Service definitions"
  type = map(object({
    name                = string
    location            = string
    sku                 = string
    semantic_search_sku = string
    partition_count     = number
    replica_count       = number
    hosting_mode        = string
    tags                = optional(map(string))
  }))
}

variable "resource_group_name" {
  type = string
}
