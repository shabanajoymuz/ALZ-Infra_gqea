module "gquea-nsg" {
  source              = "git::ssh://git@ssh.dev.azure.com/v3/2GTHR/ALZ-Infra/terraform-modules//modules/networking/terraform-azure-nsg?ref=main"
  for_each            = var.inputs.nsgs
  nsg_name            = "nsg-gqea-vm-${var.inputs.location_code}-01"
  location            = var.inputs.default_location
  resource_group_name = local.networking_rg_name
  subnet_id           = local.vm_subnet_id
  tags                = each.value.tags
  security_rules      = try(each.value.security_rules, {})
}
