
locals {
  project_name = "nyc-taxi-data-platform"
  environment  = "dev"

  common_tags = {
    project     = local.project_name
    environment = local.environment
    managed_by  = "Terraform"
    workload    = "data-platform-engineering"
    data_domain = "transportation"
    owner       = "data-platform-engineering"
  }

  containers = toset([
    "raw",
    "bronze",
    "silver",
    "gold",
    "managed"
  ])
}
