# # MongoDB vCore Cluster Configuration
# # This file creates an Azure MongoDB vCore cluster using the terraform-azure-mongocluster module

module "mongodb_cluster" {
  source                               = "git::ssh://git@ssh.dev.azure.com/v3/2GTHR/ALZ-Infra/terraform-modules//modules/data/terraform-azure-mongocluster?ref=main"
  mongo_cluster_name                   = "mongodb-gqea-${var.inputs.location_code}-01"
  mongo_cluster_location               = var.inputs.default_location
  mongo_cluster_resource_group_name    = local.coreservices_rg_name
  mongo_cluster_administrator_username = var.inputs.mongo_cluster.administrator_username
  mongo_cluster_administrator_password = local.mongodb_password
  mongo_cluster_compute_tier           = var.inputs.mongo_cluster.compute_tier
  mongo_cluster_version                = var.inputs.mongo_cluster.version
  mongo_cluster_storage_size_in_gb     = var.inputs.mongo_cluster.storage_size_in_gb
  mongo_cluster_shard_count            = var.inputs.mongo_cluster.shard_count
  mongo_cluster_high_availability_mode = var.inputs.mongo_cluster.high_availability_mode
  mongo_cluster_public_network_access  = var.inputs.mongo_cluster.public_network_access
  mongo_cluster_tags                   = var.inputs.mongo_cluster.tags
}

# # Diagnostic settings configuration
module "mongodb_diagnostic_settings" {
  source                     = "git::ssh://git@ssh.dev.azure.com/v3/2GTHR/ALZ-Infra/terraform-modules//modules/management/terraform-azure-diagnostics?ref=main"
  resource_name              = "mongo-db"
  resource_id                = module.mongodb_cluster.mongo_cluster_id
  log_analytics_workspace_id = local.log_analytics_workspace_id
  metric_categories_override = var.inputs.mongo_cluster.metric_categories
  log_categories_override    = var.inputs.mongo_cluster.log_categories
  depends_on = [module.mongodb_cluster]
}

# # Private endpoint configuration
module "mongodb_private_endpoint" {
  source                               = "git::ssh://git@ssh.dev.azure.com/v3/2GTHR/ALZ-Infra/terraform-modules//modules/networking/terraform-azure-privateendpoint?ref=main"
  private_endpoint_name                = "pe-${module.mongodb_cluster.mongo_cluster_name}"
  private_endpoint_location            = var.inputs.default_location
  private_endpoint_resource_group_name = local.networking_rg_name
  private_endpoint_subnet_id           = local.pe_subnet_id
  private_service_connection_name      = "psc-${module.mongodb_cluster.mongo_cluster_name}"
  private_connection_resource_id       = module.mongodb_cluster.mongo_cluster_id
  subresource_names                    = ["MongoCluster"]
  is_manual_connection                 = var.inputs.mongo_cluster.is_manual_connection

  private_dns_zone_group = {
    name                 = lower("dns-${var.inputs.resource_prefix}-${var.inputs.location_code}-${var.inputs.instance_number}")
    private_dns_zone_ids = [local.mongodb_dns_zone]
  }
  private_endpoint_tags = var.inputs.mongo_cluster.tags
  depends_on = [module.mongodb_cluster]
}
