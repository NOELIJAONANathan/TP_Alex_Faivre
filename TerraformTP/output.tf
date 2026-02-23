output "resource_group_id" {
  value = azurerm_resource_group.limayrac.id
}

output "resource_group_location" {
  value = azurerm_resource_group.limayrac.location
}

output "storage_account_name" {
  value = azurerm_storage_account.stockage_tp.name
}

output "vnet_id" {
  value = azurerm_virtual_network.vnet_tp.id
}