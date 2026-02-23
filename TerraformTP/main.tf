# 1. Le Resource Group unique
resource "azurerm_resource_group" "limayrac" {
  name     = var.resource_group_name
  location = var.location
  tags     = var.tags
}

# 2. Le suffixe aléatoire pour le stockage
resource "random_string" "suffix" {
  length  = 6
  special = false
  upper   = false
}

# 3. Le Storage Account (Niveau 2)
resource "azurerm_storage_account" "stockage_tp" {
  name                     = "stnathan${random_string.suffix.result}" 
  resource_group_name      = azurerm_resource_group.limayrac.name
  location                 = azurerm_resource_group.limayrac.location
  account_tier             = "Standard"
  account_replication_type = "LRS"

  tags = azurerm_resource_group.limayrac.tags
}

# 4. Le Virtual Network & Subnet (Niveau 2 corrigé)
resource "azurerm_virtual_network" "vnet_tp" {
  name                = "vnet-nathan"
  address_space       = var.vnet_address_space
  location            = azurerm_resource_group.limayrac.location
  resource_group_name = azurerm_resource_group.limayrac.name

  subnet {
    name             = "subnet-internal"
    address_prefixes = ["10.0.1.0/24"]
  }
}