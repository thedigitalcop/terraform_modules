terraform {
  required_providers {
    azurerm = {
      source  = "hashicorp/azurerm"
      version = "4.47.0"
    }
  }
}

provider "azurerm" {
  # Configuration options
  client_id                   = var.client_id
  client_secret               = var.client_secret
  tenant_id                   = var.tenant_id
  subscription_id             = var.subscription_id
  features {}
}

resource "azurerm_resource_group" "rg-app" {
  name     = "rg-terraform-storage-${var.environment}-2"
  location = "East US"
}

resource "azurerm_resource_group" "rg-apps" {
  name     = "rg-terraform-storage-${var.environment}-${var.myadd}"
  location = "East US"
}


