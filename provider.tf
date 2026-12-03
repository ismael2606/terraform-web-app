terraform {
  required_version = ">= 1.6" # why: refuse to run on an ancient Terraform
  required_providers {
    azurerm = {
      source  = "hashicorp/azurerm" # why: the official Azure provider
      version = "~> 4.0"            # why: pin to the v4.x line so upgrades don't surprise you
    }
  }
}

provider "azurerm" {
  features {}                              # why: required empty block; azurerm won't initialize without it
  resource_provider_registrations = "none" # why: we registered Microsoft.Web by hand (prereq) — stops azurerm trying to bulk-register everything and erroring
}
