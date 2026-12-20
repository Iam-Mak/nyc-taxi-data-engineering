
# Azure Databricks Workspace
resource "azurerm_databricks_workspace" "main" {
  name                = var.workspace_name
  resource_group_name = data.terraform_remote_state.foundation.outputs.resource_group_name
  location            = data.terraform_remote_state.foundation.outputs.resource_group_location

  sku                         = var.sku
  managed_resource_group_name = var.managed_resource_group_name

  tags = data.terraform_remote_state.foundation.outputs.common_tags
}

# Databricks Access Connector
resource "azurerm_databricks_access_connector" "main" {
  name                = var.access_connector_name
  resource_group_name = data.terraform_remote_state.foundation.outputs.resource_group_name
  location            = data.terraform_remote_state.foundation.outputs.resource_group_location

  identity {
    type = "SystemAssigned"
  }

  tags = data.terraform_remote_state.foundation.outputs.common_tags
}

# Grant the Access Connector managed identity access to ADLS Gen2 containers
resource "azurerm_role_assignment" "storage_access" {
  for_each = toset(["raw", "bronze", "silver", "gold", "managed"])

  scope = "${data.terraform_remote_state.foundation.outputs.storage_account_id}/blobServices/default/containers/${each.value}"

  role_definition_name = "Storage Blob Data Contributor"

  principal_id   = azurerm_databricks_access_connector.main.identity[0].principal_id
  principal_type = "ServicePrincipal"

  skip_service_principal_aad_check = true
}
