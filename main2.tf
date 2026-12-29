#Terraform block tells Terraform which providers your configuration requires and which provider versions are acceptable.

terraform {
  required_providers {
    azurerm = {
      source  = "hashicorp/azurerm"
      version = "~> 4.0"
    }
  }

  backend "azurerm" {

    storage_account_name = "tfstatebushra2026xyz"
    container_name       = "tfstate"
    key                  = "terraform.tfstate"

    use_azuread_auth = true
    use_cli          = true
  }



}

provider "azurerm" {
  features {}
}

#subscription_id = "8f3326da-3060-43e3-9d1c-a239c61048ad"

#define the resource group that you want to import

resource "azurerm_resource_group" "b-rg" {

  name     = "b-rg"
  location = "Central India"
}


/*
#creating a resource group

resource "azurerm_resource_group" "rg"{
    
    name = "demo-rg"
    location = "East Us"
}


#variable referencing
resource "azurerm_resource_group" "terr-rg"{
    
    name = var.resource_group_name
    location = var.location
}



#variables & modules
#Here we use the resource group module


module "dev-rg" {
    source = "./modules/resourcegroups"

    rgname = "l1-demo"
    rglocation = "Central India"
}

module "prod-rg"{
    source = "./modules/resourcegroups"

    rgname = "l2-demo"
    rglocation = "West Us"
}


locals {
  name = "terraform"

  rg_name = "rg-${var.environment1}-${local.name}"
}

output "resource_group_name" {
  value = local.rg_name
}



########### Expressions ##########

# declare locals

locals {

  # String concatenation
  resource_group_name = "rg-${var.environments}-project"

  # Arithmetic expression
  total_disks = var.vm_count1 * 2

  # Comparison expression
  is_large_deployment = var.vm_count1 > 2

  # Logical expression
  backup_required = var.enable_backups && var.vm_count1 > 1

  # String
  deployment_location = var.locations
}





########### Functions ##########
locals{

    group_name = upper("rg-${var.environments}-project")

    replace_text = replace("rg-${var.environments}-project", "${var.environments}", "Testing")

    lookup = lookup(var.tag,"owner", "mona")

    #region = contains(var.location, "Us")

}


######conditional Expressions

locals {

    backup_enabled = var.environments == "prod" ? true : false

    select_vm_size =  var.environments == "prod" ? "Standard_D4s_v5" : var.vm_size

    environment_type = var.environments == "prod" ? "Production" : "Non-Production"
}



### For Expressions

locals {

    dev_vms = [
        for vms in var.vm_lists : "dev-${vms}"
    ]
}


#### modules with for-each

module "resource_groups"{
    source = "./modules/resourcegroups"

    for_each = var.resource_groups

    rgname = each.key
    location = each.value.location
    environment = each.value.environment
}



############ Count

resource "azurerm_resource_group" "rg_count"{
    count = 3
    name = "rg-${count.index}"
    location = "central india"
}


###############3 Dynamic block

resource "azurerm_network_security_group" "nsg"{

    name = "nsg_dynamic"
    resource_group_name = "rg-demo"
    location = "central India"
 
dynamic "security_rule" {
    for_each = var.security_rules

    content {
        name = "allow-${security_rule.key}"
        priority = security_rule.value.priority
        direction = "Inbound"
        access = "Allow"
        protocol = "Tcp"
        source_port_range = "*"
        destination_port_range = security_rule.value.port
        source_address_prefix = security_rule.value.source_address
        destination_address_prefix = "*"

         }
    }

}


############## state locking1

resource "azurerm_resource_group" "nsg"{
    
    name = "vnet"
    location = "central india"

}
*/
