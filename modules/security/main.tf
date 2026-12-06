variable "region_name" { type = string }
variable "environment" { type = string }
variable "tenant_id"   { type = string }

resource "azurerm_key_vault" "regional_kv" {
  name                        = "kv-${var.environment}-${substr(var.region_name, 0, 6)}"
  location                    = var.region_name
  resource_group_name         = "rg-security-${var.environment}-${var.region_name}"
  tenant_id                   = var.tenant_id
  sku_name                    = "standard"
  purge_protection_enabled    = true
  enable_rbac_authorization   = true
}
