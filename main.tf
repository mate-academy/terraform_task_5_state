terraform {
  required_providers {
    azurerm = {
      source  = "hashicorp/azurerm"
      version = "5.16.0"

    }
  }

  backend "azurerm" {
    storage_account_name = "terrtask5"
    container_name       = "tfstate"
    key                  = "terraform.tfstate"
    resource_group_name  = "tfstate"
    use_oidc             = true
  }
}

provider "azurerm" {
  features {}
  use_oidc = true
}


resource "azurerm_resource_group" "example" {
  name     = "yevhenii-res-group"
  location = "East Us"
}