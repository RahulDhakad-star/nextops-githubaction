terraform {
  required_version = ">= 1.5.0"

  required_providers {
    azurerm = {
      source  = "hashicorp/azurerm"
      version = "~> 5.0"
    }
    random = {
      source  = "hashicorp/random"
      version = "~> 3.6"
    }
  }

  backend "azurerm" {
    resource_group_name  = "B18_G2_RG"
    storage_account_name = "b18g2groupstoragedec"
    container_name       = "test"
    key                  = "preproduction.terraform.tfstate"
  }
}

provider "azurerm" {
  features {}
}
