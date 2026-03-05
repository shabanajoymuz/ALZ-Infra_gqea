locals {
  networking_rg_name         = data.azurerm_resource_group.groups["networking"].name
  coreservices_rg_name       = data.azurerm_resource_group.groups["coreservices"].name
  vm_rg_name                 = data.azurerm_resource_group.groups["vm"].name
  vnet_id                    = data.azurerm_virtual_network.gqea_vnet.id
  vm_subnet_id               = data.azurerm_subnet.gqea_subnet["vm-subnet"].id
  pe_subnet_id               = data.azurerm_subnet.gqea_subnet["pe-subnet"].id
  log_analytics_workspace_id = data.azurerm_log_analytics_workspace.log_analytics_workspace.id
  openai_dns_zone            = data.azurerm_private_dns_zone.gqea_dns_zones["openai"].id
  openai_lang_dns_zone       = data.azurerm_private_dns_zone.gqea_dns_zones["cognitive_services"].id
  mongodb_dns_zone           = data.azurerm_private_dns_zone.gqea_dns_zones["mongocluster_cosmos"].id
  storage_account_dns_zone   =  data.azurerm_private_dns_zone.gqea_dns_zones["storage_account"].id
  recovery_vault_rg          = data.azurerm_recovery_services_vault.rsv.resource_group_name
  recovery_vault_name        = data.azurerm_recovery_services_vault.rsv.name
  backup_policy_id           = data.azurerm_backup_policy_vm.backup_policy.id
  mongodb_password = data.azurerm_key_vault_secret.gqeamongopwd.value
  vm_password = data.azurerm_key_vault_secret.gqeavmpwd.value
}
