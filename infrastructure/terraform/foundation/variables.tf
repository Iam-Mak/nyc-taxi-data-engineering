
variable "subscription_id" {
  description = "Azure subscription ID for infrastructure deployment"
  type        = string
  nullable    = false
}

variable "location" {
  description = "Azure region for project infrastructure"
  type        = string
  default     = "centralindia"
}

variable "resource_group_name" {
  description = "Name of the Azure resource group"
  type        = string
  default     = "rg-nyc-taxi-data-eng"

  validation {
    condition     = length(var.resource_group_name) >= 1 && length(var.resource_group_name) <= 90
    error_message = "Resource group name must contain between 1 and 90 characters."
  }
}

variable "storage_account_name" {
  description = "Globally unique ADLS Gen2 storage account name"
  type        = string
  nullable    = false

  validation {
    condition = (
      length(var.storage_account_name) >= 3 &&
      length(var.storage_account_name) <= 24 &&
      can(regex("^[a-z0-9]+$", var.storage_account_name))
    )
    error_message = "Storage account name must be 3-24 characters and contain only lowercase letters and numbers."
  }
}