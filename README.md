# IaC-Lab-2

- Replace <appId>, <password>, <tenant>, <subscription_id> with your Lab 2 service principal details.
- Replace <acr_name>, <acr_username>, <acr_password>, <workspace_key> with actual values (retrieve via az acr credential show and az monitor log-analytics workspace show).
- Store ACR and Log Analytics credentials in Key Vault (from Lab 2) and reference them in Terraform using data.azurerm_key_vault_secret.
- Ensure the VNet and subnet names match Lab 2 (lab-vnet, public-subnet).


# Azure Container Instances Web App
Deployed a containerized web dashboard on Azure ACI using Docker and Terraform, integrated with VNet, Key Vault, and Log Analytics for secure, monitored infrastructure.

## Setup
1. Build Docker image: `docker build -t my-cloud-dashboard:latest .`
2. Push to ACR: `docker push myacr<timestamp>.azurecr.io/my-cloud-dashboard:latest`
3. Deploy with Terraform: `terraform apply`

## Outcomes
- Deployed a professional web app in a secure VNet (Lab 2).
- Integrated Log Analytics for container monitoring.
- Secured credentials in Key Vault.
- Achieved scalable, production-like infrastructure.