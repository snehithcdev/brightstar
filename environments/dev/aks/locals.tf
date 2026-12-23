locals {
  aks_subnet_id = data.terraform_remote_state.network.outputs.spoke_subnet_ids["snet-aks-nodes"]
  acr_id        = data.terraform_remote_state.shared.outputs.acr_id
  key_vault_id  = data.terraform_remote_state.shared.outputs.key_vault_id
}
