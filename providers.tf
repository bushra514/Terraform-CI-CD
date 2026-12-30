#This tells we need azurerm provider from the source hashicorp with the given version

terraform{
    required_providers {
        azurerm = {
            source = "hashicorp/azurerm"
            version = "~>.4.0"
        }
    } 
}

# this configures the azure provider

provider "azurerm"{
    features {}
}