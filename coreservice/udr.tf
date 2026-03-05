module "gqea-udr" {
  source                  = "git::ssh://git@ssh.dev.azure.com/v3/2GTHR/ALZ-Infra/terraform-modules//modules/networking/terraform-azure-udr?ref=main"
  for_each                = var.inputs.udrs
  udr_name                = "rt-gqea-vm-${var.inputs.location_code}-01"
  udr_location            = var.inputs.default_location
  udr_resource_group_name = local.networking_rg_name
  udr_tags                = each.value.tags
  udr_routes              = try(each.value.routes, {})
  subnet_associations = {
    "vm-subnet" = {
      subnet_id = local.vm_subnet_id
    }
  }
}
