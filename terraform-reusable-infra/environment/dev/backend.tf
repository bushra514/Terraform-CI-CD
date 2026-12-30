terraform {
  backend "azurerm" {

    resource_group_name  = "b-rg"
    storage_account_name = "tfstatebushra2026xyz"
    container_name       = "tfstate"
    key                  = "dev.terraform.tfstate"

    use_oidc         = true
    use_azuread_auth = true
  }
}