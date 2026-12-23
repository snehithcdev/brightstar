variable "subscription_id" {
  description = "Azure subscription to deploy into"
  type        = string
}

variable "aks_admin_object_id" {
  description = "Entra object ID given AKS RBAC Cluster Admin on the cluster."
  type        = string
}
