terraform {
  backend "azurerm" {
    resource_group_name  = "rg-tfstate-final-jr"
    storage_account_name = "sttfstatefinaljr048141"
    container_name       = "tfstate"
    key                  = "proyecto-final-windows.terraform.tfstate"
  }
}