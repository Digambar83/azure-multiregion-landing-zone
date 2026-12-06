terraform {
  required_version = ">= 1.9.0"
  required_providers {
    azurerm = {
      source  = "hashicorp/azurerm"
      version = "~> 4.0"
    }
  }
}

provider "azurerm" {
  features {}
}

module "network_india" {
  source             = "../../modules/network"
  region_name        = "centralindia"
  environment        = "prod"
  vnet_address_space = ["10.10.0.0/16"]
  subnet_prefixes = {
    frontend = "10.10.1.0/24"
    backend  = "10.10.2.0/24"
    database = "10.10.3.0/24"
    bastion  = "10.10.4.0/26"
  }
}

module "network_usa" {
  source             = "../../modules/network"
  region_name        = "eastus"
  environment        = "prod"
  vnet_address_space = ["10.20.0.0/16"]
  subnet_prefixes = {
    frontend = "10.20.1.0/24"
    backend  = "10.20.2.0/24"
    database = "10.20.3.0/24"
    bastion  = "10.20.4.0/26"
  }
}
