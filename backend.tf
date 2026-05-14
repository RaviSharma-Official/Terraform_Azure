terraform {
  backend "azurerm" {
    resource_group_name  = "tfstate-day04"
    storage_account_name = "mytfstorageday4"
    container_name       = "tfstatecontainer"
    key                  = "dev.terraform.tfstate"
  }
}