terraform {
  required_version = ">= 1.8.4"

  required_providers {
    azurerm = {
      source  = "hashicorp/azurerm"
      version = "3.105.0"
    }
  }

  backend "azurerm" {
    resource_group_name  = "tfstate"
    storage_account_name = "tfstatetkach18216"
    container_name       = "tfstate"
    key                  = "terraform.tfstate"

    use_oidc         = true
    use_azuread_auth = true
  }
}

provider "azurerm" {
  features {}
  use_oidc = true
}

resource "azurerm_resource_group" "example" {
  name     = "terraform-remote-state-demo"
  location = "North Europe"
}

output "resource_group_id" {
  value = azurerm_resource_group.example.id
}