resource "azurerm_container_group" "aci" {
  name                = "my-cloud-dashboard"
  location            = var.location
  resource_group_name = var.resource_group_name
  ip_address_type     = "Private"
  subnet_ids          = [var.subnet_id]
  os_type             = "Linux"

  container {
    name   = "dashboard"
    image  = "${var.acr_name}.azurecr.io/my-cloud-dashboard:latest"
    cpu    = "0.5"
    memory = "1.5"

    ports {
      port     = 80
      protocol = "TCP"
    }
  }

  image_registry_credential {
    server   = "${var.acr_name}.azurecr.io"
    username = "<acr_username>" # From az acr credential show
    password = "<acr_password>" # Store in Key Vault
  }

  diagnostics {
    log_analytics {
      workspace_id  = var.log_analytics_workspace_id
      workspace_key = "<workspace_key>" # Store in Key Vault
    }
  }

  tags = {
    environment = "Lab"
  }
}

output "aci_fqdn" {
  value = azurerm_container_group.aci.fqdn
}

variable "resource_group_name" {}
variable "location" {}
variable "subnet_id" {}
variable "acr_name" {}
variable "key_vault_id" {}
variable "log_analytics_workspace_id" {}