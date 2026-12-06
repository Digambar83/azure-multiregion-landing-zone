resource "azurerm_virtual_network" "regional_vnet" {
  name                = "vnet-${var.environment}-${var.region_name}"
  location            = var.region_name
  resource_group_name = "rg-network-${var.environment}-${var.region_name}"
  address_space       = var.vnet_address_space
}

resource "azurerm_subnet" "frontend" {
  name                 = "snet-frontend"
  resource_group_name  = "rg-network-${var.environment}-${var.region_name}"
  virtual_network_name = azurerm_virtual_network.regional_vnet.name
  address_prefixes     = [var.subnet_prefixes.frontend]
}

resource "azurerm_subnet" "backend" {
  name                 = "snet-backend"
  resource_group_name  = "rg-network-${var.environment}-${var.region_name}"
  virtual_network_name = azurerm_virtual_network.regional_vnet.name
  address_prefixes     = [var.subnet_prefixes.backend]
}

resource "azurerm_subnet" "database" {
  name                 = "snet-database"
  resource_group_name  = "rg-network-${var.environment}-${var.region_name}"
  virtual_network_name = azurerm_virtual_network.regional_vnet.name
  address_prefixes     = [var.subnet_prefixes.database]
}

resource "azurerm_subnet" "bastion" {
  name                 = "AzureBastionSubnet"
  resource_group_name  = "rg-network-${var.environment}-${var.region_name}"
  virtual_network_name = azurerm_virtual_network.regional_vnet.name
  address_prefixes     = [var.subnet_prefixes.bastion]
}
