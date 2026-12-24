resource "azurerm_kubernetes_cluster" "aks" {
  name                = "aks-brightstar-dev"
  location            = data.azurerm_resource_group.brightstar.location
  resource_group_name = data.azurerm_resource_group.brightstar.name
  dns_prefix          = "aks-brightstar-dev"
  sku_tier            = "Free"

  local_account_disabled    = true
  oidc_issuer_enabled       = true
  workload_identity_enabled = true

  default_node_pool {
    name                 = "system"
    vm_size              = "Standard_D2as_v4"
    vnet_subnet_id       = local.aks_subnet_id
    auto_scaling_enabled = true
    min_count            = 1
    max_count            = 2

    upgrade_settings {
      max_surge                     = "10%"
      drain_timeout_in_minutes      = 0
      node_soak_duration_in_minutes = 0
    }
  }

  identity {
    type = "SystemAssigned"
  }

  azure_active_directory_role_based_access_control {
    azure_rbac_enabled = true
    tenant_id          = data.azurerm_client_config.current.tenant_id
  }

  network_profile {
    network_plugin      = "azure"
    network_plugin_mode = "overlay"
    network_data_plane  = "cilium"
    network_policy      = "cilium"
    pod_cidr            = "192.168.0.0/16"
    service_cidr        = "172.16.0.0/16"
    dns_service_ip      = "172.16.0.10"
  }

  tags = { project = "brightstar", managed_by = "terraform" }
}
