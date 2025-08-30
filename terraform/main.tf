provider "azurerm" {
  features {}
  client_id     = "<appId>"     # From Lab 2 service principal
  client_secret = "<password>"
  tenant_id     = "<tenant>"
  subscription_id = "<subscription_id>"
}

module "network" {
  source = "./modules/network"
  resource_group_name = "VNet-Lab"
  vnet_name = "lab-vnet"
  subnet_name = "public-subnet"
}

module "aci" {
  source = "./modules/aci"
  resource_group_name = "VNet-Lab"
  location = "East US"
  subnet_id = module.network.subnet_id
  acr_name = "myacr<timestamp>" # Replace with your ACR name
  key_vault_id = module.security.key_vault_id
  log_analytics_workspace_id = module.monitoring.log_analytics_workspace_id
}

module "security" {
  source = "./modules/security"
  resource_group_name = "VNet-Lab"
  location = "East US"
}

module "monitoring" {
  source = "./modules/monitoring"
  resource_group_name = "VNet-Lab"
  location = "East US"
}