output "resource_group_name" {
  description = "Resource group name"
  value       = azurerm_resource_group.dr.name
}

output "vnet_id" {
  description = "VNet ID"
  value       = azurerm_virtual_network.dr.id
}

output "sql_server_fqdn" {
  description = "SQL Server FQDN"
  value       = azurerm_mssql_server.dr.fully_qualified_domain_name
}

output "sql_database_id" {
  description = "SQL Database ID"
  value       = azurerm_mssql_database.dr.id
}

output "storage_account_name" {
  description = "Storage account name"
  value       = azurerm_storage_account.dr.name
}

output "storage_account_id" {
  description = "Storage account ID"
  value       = azurerm_storage_account.dr.id
}

output "recovery_vault_id" {
  description = "Recovery vault ID"
  value       = azurerm_recovery_services_vault.dr.id
}
