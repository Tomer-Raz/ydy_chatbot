output "openai_account_ids" {
  description = "Map of OpenAI account names to their IDs"
  value = {
    for k, acc in azurerm_cognitive_account.OpenAI :
    k => acc.id
  }
}
