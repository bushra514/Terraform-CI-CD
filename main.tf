#Terraform block tells Terraform which providers your configuration requires and which provider versions are acceptable.

terraform{
    required_providers{
        azurerm = {
            source = "hashicorp/azurerm"
            version = "~> 4.0"
        }
    }
}

provider "azurerm"{
    features {}

    subscription_id = "8f3326da-3060-43e3-9d1c-a239c61048ad"
}

#creating a resource group

resource "azurerm_resource_group" "rg"{
    
    name = "demo-rg"
    location = "Central India"
}
