# Azure OpenAI Configuration
module "openai_account" {
  source                                                 = "git::ssh://git@ssh.dev.azure.com/v3/2GTHR/ALZ-Infra/terraform-modules//modules/ai-ml/terraform-azure-openai?ref=main"
  openai_account_name                                    = "openai-gqea-${var.inputs.location_code}-01"
  openai_account_location                                = var.inputs.default_location
  openai_account_resource_group_name                     = local.coreservices_rg_name
  openai_account_sku_name                                = var.inputs.openai_account.sku_name
  openai_account_public_network_access_enabled           = var.inputs.openai_account.public_network_access_enabled
  openai_account_custom_subdomain_name                   = var.inputs.openai_account.custom_subdomain_name
  openai_account_identity                                = var.inputs.openai_account.identity
  openai_account_network_acls                            = var.inputs.openai_account.network_acls
  openai_account_customer_managed_key_id                 = var.inputs.openai_account.customer_managed_key_id
  openai_account_customer_managed_key_identity_client_id = var.inputs.openai_account.identity_client_id
  openai_account_local_auth_enabled                      = var.inputs.openai_account.local_auth_enabled
  openai_grant_cognitive_services_user_role              = var.inputs.openai_account.role_assignment
  openai_account_tags                                    = var.inputs.openai_account.tags

  # Model deployments
  openai_language_model_deployments  = var.inputs.openai_account.gpt_model_deployments
  openai_embedding_model_deployments = var.inputs.openai_account.embedding_model_deployment

  # Diagnostic settings configuration
  openai_diagnostic_settings_enabled  = var.inputs.openai_account.diagnostic_settings_enabled
  openai_log_analytics_workspace_id   = local.log_analytics_workspace_id
  openai_diagnostic_log_categories    = var.inputs.openai_account.diagnostic_log_categories
  openai_diagnostic_metric_categories = var.inputs.openai_account.diagnostic_metric_categories
}

# Private endpoint configuration
module "openai_private_endpoint" {
  source                               = "git::ssh://git@ssh.dev.azure.com/v3/2GTHR/ALZ-Infra/terraform-modules//modules/networking/terraform-azure-privateendpoint?ref=main"
  private_endpoint_name                = "pe-${module.openai_account.openai_account_name}"
  private_endpoint_location            = var.inputs.default_location
  private_endpoint_resource_group_name = local.networking_rg_name
  private_endpoint_subnet_id           = local.pe_subnet_id
  private_service_connection_name      = "psc-${module.openai_account.openai_account_name}"
  private_connection_resource_id       = module.openai_account.openai_account_id
  subresource_names                    = ["account"]
  is_manual_connection                 = var.inputs.openai_account.is_manual_connection

  private_dns_zone_group = {
    name                 = lower("dns-${var.inputs.resource_prefix}-${var.inputs.location_code}-${var.inputs.instance_number}")
    private_dns_zone_ids = [local.openai_dns_zone]
  }
  private_endpoint_tags = var.inputs.openai_account.tags
  depends_on = [module.openai_account]
}




