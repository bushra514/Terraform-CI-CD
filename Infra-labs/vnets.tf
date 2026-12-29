resource "azurerm_virtual_network" "terr-vnet1" {

  resource_group_name = azurerm_resource_group.rg.name
  location            = azurerm_resource_group.rg.location

  name          = "terr-vnet1"
  address_space = ["10.0.0.0/24"]
}

resource "azurerm_subnet" "dev-subnet" {
  name                 = "dev-subnet"
  resource_group_name  = azurerm_resource_group.rg.name
  virtual_network_name = azurerm_virtual_network.terr-vnet1.name
  address_prefixes     = ["10.0.0.0/26"]
}