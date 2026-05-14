resource "azurerm_resource_group" "noidanew" {
  name     = "rg-noida-new"
  location = "East US"

  tags = { environment = var.environment }
}

resource "azurerm_storage_account" "noida2str" {
  name                     = "noida2storage"
  resource_group_name      = azurerm_resource_group.noidanew.name
  location                 = azurerm_resource_group.noidanew.location
  account_tier             = "Standard"
  account_replication_type = "LRS"

  tags = {
    environment = var.environment
  }

}
data "azurerm_client_config" "current" {

}

resource "azurerm_key_vault" "keyvault01" {
  name                = "keyvault-ado-01"
  resource_group_name = azurerm_resource_group.noidanew.name
  location            = "East US"
  tenant_id           = data.azurerm_client_config.current.tenant_id
  sku_name            = "standard"

  #recommended security setting
  purge_protection_enabled   = false
  soft_delete_retention_days = 7

  tags = {
    environment = var.environment
  }
}

