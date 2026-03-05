
module "gqea_network_interfaces" {
  source                  = "git::ssh://git@ssh.dev.azure.com/v3/2GTHR/ALZ-Infra/terraform-modules//modules/networking/terraform-azure-nic?ref=main"
  nic_name                = "nic-gqea-vm-${var.inputs.location_code}-01"
  nic_location            = var.inputs.default_location
  nic_resource_group_name = local.vm_rg_name
  nic_ip_configurations = [
    {
      name                          = "internal"
      subnet_id                     = local.vm_subnet_id
      private_ip_address_allocation = "Dynamic"
      public_ip_address_id          = null
    }
  ]
  nic_tags = merge(var.inputs.gqea_vm.tags, {
    Purpose = "openai-vm"
    VM_Type = "Windows"
  })
}


module "gqea_vms" {
  source                          = "git::ssh://git@ssh.dev.azure.com/v3/2GTHR/ALZ-Infra/terraform-modules//modules/compute/terraform-azure-windows-vm?ref=main"
  vm_name                         = "vmgqea01"
  vm_location                     = var.inputs.default_location
  vm_resource_group_name          = local.vm_rg_name
  vm_size                         = var.inputs.gqea_vm.size
  vm_admin_username               = var.inputs.gqea_vm.admin_username
  vm_admin_password               = local.vm_password
  vm_computer_name                = "vmgqea01"
  vm_license_type                 = "Windows_Client"
  vm_network_interface_ids        = [module.gqea_network_interfaces.nic_id]
  vm_os_disk_caching              = var.inputs.gqea_vm.os_disk.caching
  vm_os_disk_storage_account_type = var.inputs.gqea_vm.os_disk.storage_account_type
  vm_os_disk_size_gb              = var.inputs.gqea_vm.os_disk.disk_size_gb
  vm_source_image_publisher       = var.inputs.gqea_vm.source_image.publisher
  vm_source_image_offer           = var.inputs.gqea_vm.source_image.offer
  vm_source_image_sku             = var.inputs.gqea_vm.source_image.sku
  vm_source_image_version         = var.inputs.gqea_vm.source_image.version
  vm_data_disks                   = var.inputs.gqea_vm.vm_data_disks
  vm_encryption_at_host_enabled   = var.inputs.gqea_vm.secure_boot_enabled
  vm_enable_aad_login             = true
  vm_identity_type                = "SystemAssigned"
  vm_tags = merge(var.inputs.gqea_vm.tags, {
    Purpose = "gqea"
    VM_Role = "GQEA"
    OS_Type = "Windows"
  })
  depends_on = [module.gqea_network_interfaces]
}


# Diagnostic settings configuration
module "gqea_vm_diagnostic_settings" {
  source                     = "git::ssh://git@ssh.dev.azure.com/v3/2GTHR/ALZ-Infra/terraform-modules//modules/management/terraform-azure-diagnostics?ref=main"
  resource_name              = "gqea-vm"
  resource_id                = module.gqea_vms.vm_id
  log_analytics_workspace_id = local.log_analytics_workspace_id
  metric_categories_override = var.inputs.gqea_vm.metric_categories
  log_categories_override    = var.inputs.gqea_vm.log_categories
}
