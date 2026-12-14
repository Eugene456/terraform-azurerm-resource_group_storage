output "resource_group_name" {
  description = "Resource group name"
  value       = azurerm_resource_group.example.name
}

output "storage_account_name" {
  description = "Storage account name"
  value       = azurerm_storage_account.example.name
}

output "storage_blob_address" {
  description = "Storage blob address"
  value       = azurerm_storage_account.example.primary_blob_endpoint
}