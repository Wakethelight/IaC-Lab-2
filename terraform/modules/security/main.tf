data "azurerm_key_vault" "kv" {
  name                = "my-keyvault" # From Lab 2
  resource_group_name = var.resource_group_name
}

output "key_vault_id" {
  value = data.azurerm_key_vault.kv.id
}

variable "resource_group_name" {}
variable "location" {}