output "search_service_ids" {
  description = "Map of search service names to their IDs"
  value = {
    for k, svc in azurerm_search_service.search :
    k => svc.id
  }
}
