variable "subscription_id" {
  description = "Azure subscription ID for infrastructure deployment"
  type        = string
  nullable    = false
}

variable "storage_credential_name" {
  description = "Unity Catalog storage credential name"
  type        = string
  nullable    = false
}

variable "external_location_name" {
  description = "Unity Catalog external location name"
  type        = string
  nullable    = false
}

variable "catalog_name" {
  description = "Unity Catalog catalog name for the NYC Taxi data domain"
  type        = string
  nullable    = false
}

variable "schema_names" {
  description = "Unity Catalog data processing layer schemas"
  type        = set(string)
  nullable    = false

  validation {
    condition = (
      length(var.schema_names) > 0 &&
      alltrue([
        for schema in var.schema_names :
        can(regex("^[a-z][a-z0-9_]*$", schema))
      ])
    )
    error_message = "Schema names must start with a lowercase letter and contain only lowercase letters, numbers, and underscores."
  }
}