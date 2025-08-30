data "azurerm_log_analytics_workspace" "la" {
  name                = "my-log-analytics" # From Lab 2
  resource_group_name = var.resource_group_name
}

output "log_analytics_workspace_id" {
  value = data.azurerm_log_analytics_workspace.la.id
}

variable "resource_group_name" {}
variable "location" {}