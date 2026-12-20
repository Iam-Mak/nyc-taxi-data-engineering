variable "subscription_id" {
  description = "Azure subscription ID for infrastructure deployment"
  type        = string
  nullable    = false
}

variable "workspace_name" {
  description = "Azure Databricks workspace name"
  type        = string
  nullable    = false
}

variable "managed_resource_group_name" {
  description = "Resource group managed by Azure Databricks"
  type        = string
  nullable    = false
}

variable "access_connector_name" {
  description = "Azure Databricks Access Connector name"
  type        = string
  nullable    = false
}

variable "sku" {
  description = "Azure Databricks workspace pricing tier"
  type        = string
  default     = "premium"

  validation {
    condition     = contains(["premium", "trial"], var.sku)
    error_message = "SKU must be premium or trial."
  }
}