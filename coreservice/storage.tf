module "gqea-storage_account" {
  source                              = "git::ssh://git@ssh.dev.azure.com/v3/2GTHR/ALZ-Infra/terraform-modules//modules/storage/terraform-azure-storageaccount?ref=main"
  storage_account_resource_group_name = local.coreservices_rg_name
  storage_account_name                = "stgqea${var.inputs.location_code}01"
  storage_account_location            = var.inputs.default_location
  storage_account_tier                = var.inputs.storage_account.account_tier
  storage_account_replication_type    = var.inputs.storage_account.account_replication_type
  storage_account_kind                = var.inputs.storage_account.account_kind
  storage_account_access_tier         = var.inputs.storage_account.access_tier
  storage_account_public_network_access_enabled   = var.inputs.storage_account.public_network_access_enabled 
  storage_account_tags                = var.inputs.storage_account.tags
}

# Diagnostic settings configuration
module "storage_account_diagnostic_settings" {
  source                     = "git::ssh://git@ssh.dev.azure.com/v3/2GTHR/ALZ-Infra/terraform-modules//modules/management/terraform-azure-diagnostics?ref=main"
  resource_name              = "diag-storage-account"
  resource_id                = module.gqea-storage_account.storage_account_id
  log_analytics_workspace_id = local.log_analytics_workspace_id
  metric_categories_override = var.inputs.storage_account.metric_categories
  log_categories_override    = var.inputs.storage_account.log_categories
}

# Private Endpoints for Storage Account
module "storage_blob_private_endpoint" {
  source                               = "git::ssh://git@ssh.dev.azure.com/v3/2GTHR/ALZ-Infra/terraform-modules//modules/networking/terraform-azure-privateendpoint?ref=main"
  private_endpoint_name                = "pe-${module.gqea-storage_account.storage_account_name}"
  private_endpoint_location            = var.inputs.default_location
  private_endpoint_resource_group_name = local.networking_rg_name
  private_endpoint_subnet_id           = local.pe_subnet_id
  private_service_connection_name      = "psc-${module.gqea-storage_account.storage_account_name}"
  private_connection_resource_id       = module.gqea-storage_account.storage_account_id
  subresource_names                    = ["blob"]
  is_manual_connection                 = var.inputs.storage_account.is_manual_connection

  private_dns_zone_group = {
    name                 = lower("dns-${var.inputs.resource_prefix}-${var.inputs.location_code}-${var.inputs.instance_number}")
    private_dns_zone_ids = [local.storage_account_dns_zone]
  }

  private_endpoint_tags = var.inputs.storage_account.tags
}

