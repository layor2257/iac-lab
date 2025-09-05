terraform {
  backend "azurerm" {
    resource_group_name  = "iac-glory-rg"
    storage_account_name = "iacworkshopstate7e1cf8f1"
    container_name       = "tfstate"
    key                  = "dev.terraform.tfstate"
  }
}