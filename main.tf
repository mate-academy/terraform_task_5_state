terraform {
  required_version = ">= 1.8.4"

  backend "azurerm" {
    resource_group_name  = "tfstate"
    storage_account_name = "tfstateaezakmi6832027"
    container_name       = "tfstate"
    key                  = "terraform.tfstate"
    use_oidc             = true
    use_azuread_auth     = true
  }

  required_providers {
    azurerm = {
      source  = "hashicorp/azurerm"
      version = "~> 3.105"
    }
  }
}

provider "azurerm" {
  features {}
  use_oidc        = true
  subscription_id = "0a4c7720-f6d6-4b9a-8aad-4e7a73f6d9d9"
}

resource "terraform_data" "remote_state_test" {
  input = "Terraform remote state in Azure Blob Storage"
}

output "state_test" {
  value = terraform_data.remote_state_test.output
}
