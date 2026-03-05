module "gqea_vnet" {
  source              = "git::ssh://git@ssh.dev.azure.com/v3/2GTHR/ALZ-Infra/terraform-modules//modules/networking/terraform-azure-virtualnetwork?ref=main"
  name                = "vnet-gqea-${var.inputs.location_code}-01"
  address_space       = var.inputs.vnet.address_space
  location            = var.inputs.default_location
  resource_group_name = module.resource_groups[var.inputs.vnet.resourcegroupkey].name
  tags                = var.inputs.vnet.tags
  depends_on          = [module.resource_groups]
}

module "gqea_subnet" {
  source               = "git::ssh://git@ssh.dev.azure.com/v3/2GTHR/ALZ-Infra/terraform-modules//modules/networking/terraform-azure-subnet?ref=main"
  for_each             = var.inputs.subnets
  name                 = each.value.name
  virtual_network_name = module.gqea_vnet.name
  resource_group_name  = module.resource_groups[var.inputs.vnet.resourcegroupkey].name
  address_prefix       = each.value.address_prefix
  depends_on           = [module.resource_groups, module.gqea_vnet]
}
