terraform {
  required_version = ">= 1.10"
  required_providers {
    azurerm = {
      source  = "hashicorp/azurerm"
      version = "~> 4.21"
    }
  }
  backend "azurerm" {
    resource_group_name  = "rg-terraform-state"
    storage_account_name = "storageuser"
    container_name       = "tfstate"
    key                  = "network.tfstate"
    use_oidc             = true
  }
}

provider "azurerm" {
  features {}
  resource_provider_registrations = "core"
  resource_providers_to_register  = ["Microsoft.OperationalInsights"]
  storage_use_azuread             = true
}