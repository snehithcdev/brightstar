data "terraform_remote_state" "network" {
  backend = "azurerm"
  config = {
    resource_group_name  = "rg-aksplat-tfstate-dev"
    storage_account_name = "staksplattfdev5ifcb1"
    container_name       = "tfstate"
    key                  = "dev/10-network.tfstate"
    use_azuread_auth     = true
  }
}

data "terraform_remote_state" "shared" {
  backend = "azurerm"
  config = {
    resource_group_name  = "rg-aksplat-tfstate-dev"
    storage_account_name = "staksplattfdev5ifcb1"
    container_name       = "tfstate"
    key                  = "dev/20-shared.tfstate"
    use_azuread_auth     = true
  }
}

data "azurerm_resource_group" "brightstar" {
  name = "rg-brightstar-aks-dev"
}

data "azurerm_client_config" "current" {}
