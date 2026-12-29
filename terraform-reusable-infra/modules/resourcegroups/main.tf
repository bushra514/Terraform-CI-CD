#This is the child module.
#In this we have the module structure for creating the resource group without their values.



resource "azurerm_resource_group" "rg1" {
  name     = var.rgname
  location = var.rglocation
}


