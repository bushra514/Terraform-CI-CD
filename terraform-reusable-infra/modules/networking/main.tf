resource "azurerm_virtual_network" "vnet" {

  resource_group_name = var.vnet_resource_group
  name                = var.vnet_name
  location            = var.vnet_location
  address_space       = var.address_space

}

resource "azurerm_subnet" "subnets" {
  for_each = var.subnets

  name                 = each.key
  resource_group_name  = var.vnet_resource_group
  virtual_network_name = var.vnet_name
  address_prefixes     = each.value.address_prefixes
}


/*
-each.key means variable type map(object({})) toh jo subnets k naam hoge vo h keys and
-each.value.address_prefixes means jo unke address spaces h vo values
- jitne subnets hum define krege root main.tf m vo utne for_each k through create hoge
*/