# calling the child module (networking)

terraform {
  required_providers {
    azurerm = {
      source  = "hashicorp/azurerm"
      version = "~> 4.0"
    }
  }
}

provider "azurerm" {
  features {}

}


module "resource_groups"{
    source = "../../modules/resourcegroups"

    rgname = "rg-devs"
    rglocation = " Central India"
}


module "network" {
    source = "../../modules/networking"

    vnet_resource_group = module.resource_groups.resource_group_name
    vnet_location = module.resource_groups.resource_group_location

    vnet_name = "dev_vnet"
    address_space = ["10.0.0.0/24"]

    subnets = {
        web = {
            address_prefixes =  ["10.0.0.0/26"]
        }

        database = {
            address_prefixes =  ["10.0.0.64/26"]
        }
    }
}






# outputs m jo variables ka name h wahi use krna hota h address referencing m
# root modules k attributes and child modules k variables same hone chahiye