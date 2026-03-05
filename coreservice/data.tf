data "azurerm_client_config" "current" {}

data "azurerm_resource_group" "groups" {
  for_each = var.inputs.resource_groups
  name     = each.value.name
  provider = azurerm.foundation   # optionally if needed
}

data "azurerm_virtual_network" "gqea_vnet" {
  name                = var.inputs.gqea_vnet_name
  resource_group_name = data.azurerm_resource_group.groups["networking"].name
  provider            = azurerm.foundation
}

data "azurerm_subnet" "gqea_subnet" {
  for_each             = var.inputs.gqea_subnet
  name                 = each.value.name
  resource_group_name  = data.azurerm_resource_group.groups["networking"].name
  virtual_network_name = data.azurerm_virtual_network.gqea_vnet.name
  provider             = azurerm.foundation
}

data "azurerm_log_analytics_workspace" "log_analytics_workspace" {
  name                = var.inputs.log_analytics_workspace_name
  resource_group_name = var.inputs.log_analytics_workspace_resource_group_name
  provider            = azurerm.mgmt
}


data "azurerm_private_dns_zone" "gqea_dns_zones" {
  for_each = var.inputs.private_dns_zones
  provider = azurerm.conn
  name                = each.value.name
  resource_group_name = var.inputs.dns_zone_rg
}

data "azurerm_recovery_services_vault" "rsv"{
  name = var.inputs.rsv_name
  resource_group_name = var.inputs.rsv_resource_group_name
  provider            = azurerm.mgmt
}

data "azurerm_backup_policy_vm" "backup_policy"{
recovery_vault_name = data.azurerm_recovery_services_vault.rsv.name
resource_group_name = data.azurerm_recovery_services_vault.rsv.resource_group_name
name = var.inputs.vm_backup_policy_name
provider            = azurerm.mgmt
}

# Fetch MongoDB username from Key Vault
data "azurerm_key_vault" "mgmt_kv" {
  name                = var.inputs.key_vault_name
  resource_group_name = var.inputs.key_vault_rg
  provider            = azurerm.mgmt
}


# Fetch MongoDB password from Key Vault
data "azurerm_key_vault_secret" "gqeamongopwd" {
  name         = "gqeamongopwd" # change this to your actual secret name
  key_vault_id = data.azurerm_key_vault.mgmt_kv.id
  provider            = azurerm.mgmt
}

data "azurerm_key_vault_secret" "gqeavmpwd" {
  name         = "gqeavmpwd" # change this to your actual secret name
  key_vault_id = data.azurerm_key_vault.mgmt_kv.id
  provider            = azurerm.mgmt
}










