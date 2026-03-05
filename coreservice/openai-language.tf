module "open_ai_lang" {
  source                                            = "git::ssh://git@ssh.dev.azure.com/v3/2GTHR/ALZ-Infra/terraform-modules//modules/ai-ml/terraform-azure-ai-language?ref=main"
  ai_language_enabled                               = var.inputs.openai_language.ai_language_enabled
  ai_language_account_name                          = "openai-lang-${var.inputs.location_code}-01"
  ai_language_account_location                      = var.inputs.default_location
  ai_language_account_resource_group_name           = local.coreservices_rg_name
  ai_language_account_sku_name                      = var.inputs.openai_language.sku_name
  ai_language_account_public_network_access_enabled = var.inputs.openai_language.public_network_access_enabled
  ai_language_account_custom_subdomain_name         = var.inputs.openai_language.custom_subdomain_name
  ai_language_account_identity                      = var.inputs.openai_language.identity
  ai_language_account_network_acls                  = var.inputs.openai_language.network_acls
  ai_language_grant_cognitive_services_user_role = var.inputs.openai_account.role_assignment
  ai_language_account_customer_managed_key_id       = var.inputs.openai_language.customer_managed_key_id
  ai_language_account_local_auth_enabled            = var.inputs.openai_language.local_auth_enabled
  ai_language_account_tags                          = var.inputs.openai_language.tags

  # Diagnostic settings configuration
  ai_language_diagnostic_settings_enabled  = var.inputs.openai_language.diagnostic_settings_enabled
  ai_language_log_analytics_workspace_id   = local.log_analytics_workspace_id
  ai_language_diagnostic_log_categories    = var.inputs.openai_language.diagnostic_log_categories
  ai_language_diagnostic_metric_categories = var.inputs.openai_language.diagnostic_metric_categories
}
# Private endpoint configuration
module "openailang_private_endpoint" {
  source                               = "git::ssh://git@ssh.dev.azure.com/v3/2GTHR/ALZ-Infra/terraform-modules//modules/networking/terraform-azure-privateendpoint?ref=main"
  private_endpoint_name                = "pe-${module.open_ai_lang.ai_language_account_name}"
  private_endpoint_location            = var.inputs.default_location
  private_endpoint_resource_group_name = local.networking_rg_name
  private_endpoint_subnet_id           = local.pe_subnet_id
  private_service_connection_name      = "psc-${module.open_ai_lang.ai_language_account_name}"
  private_connection_resource_id       = module.open_ai_lang.ai_language_account_id
  subresource_names                    = ["account"]
  is_manual_connection                 = var.inputs.openai_language.is_manual_connection
  private_dns_zone_group = {
    name                 = lower("dns-${var.inputs.resource_prefix}-${var.inputs.location_code}-${var.inputs.instance_number}")
    private_dns_zone_ids = [local.openai_lang_dns_zone]
  }
  private_endpoint_tags = var.inputs.openai_language.tags
  depends_on = [module.open_ai_lang]
}





