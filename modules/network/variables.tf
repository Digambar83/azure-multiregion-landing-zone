variable "region_name" {
  description = "Azure region (e.g., centralindia, eastus)"
  type        = string
}

variable "environment" {
  description = "Environment name (dev, uat, prod)"
  type        = string
}

variable "vnet_address_space" {
  description = "CIDR block for the regional Virtual Network"
  type        = list(string)
}

variable "subnet_prefixes" {
  description = "Map of subnet CIDR prefixes"
  type = object({
    frontend = string
    backend  = string
    database = string
    bastion  = string
  })
}
