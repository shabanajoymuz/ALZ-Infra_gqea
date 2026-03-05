terraform {
  required_version = ">= 1.5.0"
  required_providers {
    azurerm = {
      source  = "hashicorp/azurerm"
      version = "~> 4.0"
    }
  }
     backend "azurerm" {}
}

provider "azurerm" {
  alias           = "mgmt"
    features {}
  subscription_id = var.inputs.mgmt_subscription_id
}

provider "azurerm" {
  alias           = "conn"
    features {}
  subscription_id = var.inputs.conn_subscription_id
}

provider "azurerm" {
  alias           = "foundation"
    features {}
  subscription_id = var.inputs.foundation_subscription_id
}

provider "azurerm" {
  features {}
}