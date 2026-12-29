#data means Terraform is reading an already existing resource instead of creating a new one.

data "azurerm_key_vault" "kv" {

  name           = "b-vaultT"
  resource_group = "Central India"
}

data "azurerm_key_vault_secret" "kvs" {

  name         = "terraform-demo-secret"
  key_vault_id = azurerm_key_vault.kv.id
}