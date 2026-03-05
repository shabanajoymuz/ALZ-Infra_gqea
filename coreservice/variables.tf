
variable "inputs" {
  description = "Input values for DNS zone links"
  type = object({
    default_location                            = string
    resource_prefix                             = string
    environment                                 = string
    location_code                               = string
    instance_number                             = string
    log_analytics_workspace_name                = string
    log_analytics_workspace_resource_group_name = string
    gqea_vnet_name                              = string
    dns_zone_rg                                 = string
    rsv_name                                    = string
    rsv_resource_group_name                     = string
    vm_backup_policy_name                       = string
    mgmt_subscription_id                        = string
    conn_subscription_id                        = string
    foundation_subscription_id                  = string
    key_vault_name                              = string
    key_vault_rg                                = string

    resource_groups = map(object({
      name = string

    }))

    gqea_subnet = map(object({
      name = string
    }))

    private_dns_zones = map(object({
      name = string
    }))



    gqea_vm = object({
      size           = string
      admin_username = string
      tags           = map(string)
      secure_boot_enabled = bool
      os_disk = object({
        caching              = string
        storage_account_type = string
        disk_size_gb         = number
      })
      source_image = object({
        publisher = optional(string)
        offer     = optional(string)
        sku       = optional(string)
        version   = optional(string)
      })
      vm_data_disks = optional(list(object({
        name                 = string
        size_gb              = number
        storage_account_type = string
        create_option        = string
        source_resource_id   = string
        encryption_set_id    = string
        lun                  = number
        caching              = string
      })))
      metric_categories = list(string)
      log_categories    = list(string)
    })



    nsgs = map(object({
      security_rules = optional(map(object({
        priority                   = number
        direction                  = string
        access                     = string
        protocol                   = string
        source_port_range          = string
        destination_port_range     = string
        source_address_prefix      = string
        destination_address_prefix = string
      })))
      tags = map(string)
    }))


    udrs = map(object({
      routes = optional(map(object({
        address_prefix         = string
        next_hop_type          = string
        next_hop_in_ip_address = optional(string)
      })))
      tags = map(string)
    }))

    storage_account = object({
      account_tier                  = string
      account_replication_type      = string
      account_kind                  = string
      access_tier                   = string
      public_network_access_enabled = bool
      is_manual_connection          = bool
      metric_categories             = list(string)
      log_categories                = list(string)
      tags                          = map(string)
    })


    openai_account = object({
      kind                          = string
      sku_name                      = string
      custom_subdomain_name         = string
      public_network_access_enabled = optional(bool, false)
      role_assignment               = bool
      identity = object({
        type         = string
        identity_ids = optional(list(string))
      })
      network_acls = object({
        default_action = string
        ip_rules       = optional(list(string), [])
        virtual_network_rules = optional(list(object({
          subnet_id = string
        })), [])
      })
      customer_managed_key_id = optional(string)
      identity_client_id      = optional(string)
      local_auth_enabled      = optional(bool)
      gpt_model_deployments = map(object({
        name                   = string
        model_format           = string
        model_name             = string
        model_version          = string
        sku_name               = string
        sku_capacity           = number
        rai_policy_name        = string
        version_upgrade_option = string
      }))
      embedding_model_deployment = map(object({
        name                   = string
        model_format           = string
        model_name             = string
        model_version          = string
        sku_name               = string
        sku_capacity           = number
        rai_policy_name        = string
        version_upgrade_option = string
      }))
      diagnostic_settings_enabled  = bool
      diagnostic_log_categories    = list(string)
      diagnostic_metric_categories = list(string)
      private_endpoints_enabled    = bool
      is_manual_connection         = bool
      tags                         = map(string)
    })


    openai_language = object({
      ai_language_enabled           = bool
      sku_name                      = string
      public_network_access_enabled = optional(bool, false)
      custom_subdomain_name         = optional(string, null)
      role_assignment               = bool
      identity = object({
        type         = string
        identity_ids = optional(list(string))
      })
      network_acls = optional(object({
        default_action = string
        ip_rules       = optional(list(string), [])
        virtual_network_rules = optional(list(object({
          subnet_id                            = string
          ignore_missing_vnet_service_endpoint = optional(bool, false)
        })), [])
      }), null)
      customer_managed_key_id      = optional(string)
      identity_client_id           = optional(string)
      local_auth_enabled           = optional(bool, true)
      diagnostic_settings_enabled  = bool
      diagnostic_log_categories    = list(string)
      diagnostic_metric_categories = list(string)
      is_manual_connection         = bool
      tags                         = map(string)
    })


    mongo_cluster = object({
      administrator_username = string
      version                = string
      compute_tier           = string
      storage_size_in_gb     = number
      shard_count            = number
      high_availability_mode = string
      public_network_access  = string
      is_manual_connection   = bool
      metric_categories      = list(string)
      log_categories         = list(string)
      tags                   = map(string)
    })
  })

}
