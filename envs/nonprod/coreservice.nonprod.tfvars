inputs = {
  domain           = "gqea"           # Content Management System domain
  environment      = "nonprod"        # nonprodelopment environment
  location_code    = "frc"            # France Central
  instance_number  = 01               # Instance number (becomes 01)
  default_location = "france central" # Default location for all resources
  resource_prefix  = "gqea"

  mgmt_subscription_id                        = "655d4e2e-f3f2-466d-b5ab-b73216d93fb2"
  conn_subscription_id                        = "87493626-db83-4ae1-95f9-6c41354ce8c7"
  foundation_subscription_id                  = "944189ca-46ad-4339-aa44-16a9dd86cdbf"
  gqea_vnet_name                              = "vnet-gqea-frc-01"
  dns_zone_rg                                 = "rg-conn-hub-dns-frc-01"
  rsv_name                                    = "rsv-mgmt-frc-01"
  rsv_resource_group_name                     = "rg-mgmt-core-frc-01"
  vm_backup_policy_name                       = "vm-policy"
  log_analytics_workspace_name                = "law-mgmt-frc-01"
  log_analytics_workspace_resource_group_name = "rg-mgmt-core-frc-01"
  key_vault_name                              = "kv-mgmt-core-frc-01"
  key_vault_rg                                = "rg-mgmt-core-frc-01"

  resource_groups = {
    networking = {
      name = "rg-gqea-net-frc-01"
    }
    coreservices = {
      name = "rg-gqea-core-frc-01"
    }
    vm = {
      name = "rg-gqea-vm-frc-01"
    }
  }

  gqea_subnet = {
    "pe-subnet" = {
      name = "snet-gqea-pe-frc-01"
    }
    "vm-subnet" = {
      name = "snet-gqea-vm-frc-01"
    }
  }

  private_dns_zones = {
    openai = {
      name = "privatelink.openai.azure.com"
    }
    cognitive_services = {
      name = "privatelink.cognitiveservices.azure.com"
    }
    mongocluster_cosmos = {
      name = "privatelink.mongocluster.cosmos.azure.com"
    }
    storage_account = {
      name = "privatelink.blob.core.windows.net"
    }
  }

  nsgs = {
    "gqea-nsg" = {
      tags = {
        cloud-platform = "Azure"
        app-name       = "gqea"
        host-group     = "nonprod"
        environment    = "nonprod"
        owner          = "gqea"
        CostCenter     = "Not_Defined"
        Project        = "Not_Defined"
        service-type   = "NSG"
        Role           = "network security groups"
      }
      security_rules = {
        "Allow-RDP-Inbound" = {
          direction                  = "Inbound"
          access                     = "Allow"
          priority                   = 140
          protocol                   = "Tcp"
          destination_port_range     = "3389"
          source_port_range           = "*"
          source_address_prefix      = "10.0.1.0/26"
          destination_address_prefix = "10.4.0.64/26"
        }
        "Allow-MySQL-Inbound" = {
          direction                  = "Inbound"
          access                     = "Allow"
          priority                   = 100
          protocol                   = "Tcp"
          source_port_range          = "*"
          destination_port_range     = "3306"
          source_address_prefix      = "*"
          destination_address_prefix = "*"
        }
        "Allow-MySQL-Outbound" = {
          direction                  = "Outbound"
          access                     = "Allow"
          priority                   = 100
          protocol                   = "Tcp"
          source_port_range          = "*"
          destination_port_range     = "3306"
          source_address_prefix      = "*"
          destination_address_prefix = "*"
        }
        "Allow-HTTPS-Inbound" = {
          direction                  = "Inbound"
          access                     = "Allow"
          priority                   = 110
          protocol                   = "Tcp"
          source_port_range          = "*"
          destination_port_range     = "443"
          source_address_prefix      = "*"
          destination_address_prefix = "*"
        }
        "Allow-HTTPS-Outbound" = {
          direction                  = "Outbound"
          access                     = "Allow"
          priority                   = 110
          protocol                   = "Tcp"
          source_port_range          = "*"
          destination_port_range     = "443"
          source_address_prefix      = "*"
          destination_address_prefix = "*"
        }
        "AllowHTTP-Outbound" = {
          priority                   = 130
          direction                  = "Outbound"
          access                     = "Allow"
          protocol                   = "Tcp"
          source_port_range          = "*"
          destination_port_range     = "80"
          source_address_prefix      = "VirtualNetwork"
          destination_address_prefix = "Internet"
      }
        "Allow-MongoDB-Inbound" = {
          direction                  = "Inbound"
          access                     = "Allow"
          priority                   = 120
          protocol                   = "Tcp"
          source_port_range          = "*"
          destination_port_range     = "27017"
          source_address_prefix      = "*"
          destination_address_prefix = "*"
        }
        "Allow-MongoDB-Outbound" = {
          direction                  = "Outbound"
          access                     = "Allow"
          priority                   = 120
          protocol                   = "Tcp"
          source_port_range          = "*"
          destination_port_range     = "27017"
          source_address_prefix      = "*"
          destination_address_prefix = "*"
        }
        "Allow-CosmosDb-Inbound" = {
          direction                  = "Inbound"
          access                     = "Allow"
          priority                   = 1010
          protocol                   = "Tcp"
          source_port_range          = "*"
          destination_port_range     = "10255"
          source_address_prefix      = "*"
          destination_address_prefix = "*"
        }
        "Allow-CosmosDb-Outbound" = {
          direction                  = "Outbound"
          access                     = "Allow"
          priority                   = 1020
          protocol                   = "*"
          source_port_range          = "*"
          destination_port_range     = "10255"
          source_address_prefix      = "*"
          destination_address_prefix = "*"
        }
      }
    }
  }

  storage_account = {
    account_tier                  = "Standard"
    account_replication_type      = "LRS"
    account_kind                  = "StorageV2"
    access_tier                   = "Hot"
    is_manual_connection          = false
    public_network_access_enabled = false
    log_categories                = []
    metric_categories             = ["Transaction"]
    tags = {
      cloud-platform = "Azure"
      app-name       = "gqea"
      host-group     = "nonprod"
      environment    = "nonprod"
      owner          = "gqea"
      CostCenter     = "Not_Defined"
      Project        = "Not_Defined"
      service-type   = "az-storage"
      Role           = "storage account"
    }
  }

  mongo_cluster = {
    administrator_username = "mongodbadmin"
    compute_tier           = "M40"
    high_availability_mode = "ZoneRedundantPreferred"
    public_network_access  = "Disabled"
    shard_count            = 1
    version                = "7.0"
    storage_size_in_gb     = 1024
    is_manual_connection   = false
    metric_categories      = ["AllMetrics"]
    log_categories         = ["vCoreMongoRequests"]
    tags = {
      cloud-platform = "Azure"
      app-name       = "gqea"
      host-group     = "nonprod"
      environment    = "nonprod"
      owner          = "gqea"
      CostCenter     = "Not_Defined"
      Project        = "Not_Defined"
      service-type   = "az-cosmosDB"
      Role           = "mongodb"
    }
  }

  openai_account = {
    kind                          = "OpenAI"
    sku_name                      = "S0"
    public_network_access_enabled = false
    custom_subdomain_name         = "cgsvc-gqea"
    customer_managed_key          = false
    customer_managed_key_id       = null
    identity_client_id            = null
    role_assignment               = false
    identity = {
      type         = "SystemAssigned"
      identity_ids = null
    }
    network_acls = {
      default_action        = "Deny"
      ip_rules              = null
      virtual_network_rules = null
    }
    local_auth_enabled = true
    gpt_model_deployments = {
      gpt4o_global = {
        name                   = "gpt-4o-global"
        model_format           = "OpenAI"
        model_name             = "gpt-4o"
        model_version          = "2024-11-20"
        sku_name               = "GlobalStandard"
        sku_capacity           = 100
        rai_policy_name        = "Microsoft.DefaultV2"
        version_upgrade_option = "OnceNewDefaultVersionAvailable"
      }
      gpt4o_mini = {
        name                   = "gpt-4o-mini"
        model_format           = "OpenAI"
        model_name             = "gpt-4o-mini"
        model_version          = "2024-07-18"
        sku_name               = "GlobalStandard"
        sku_capacity           = 100
        rai_policy_name        = "Microsoft.DefaultV2"
        version_upgrade_option = "OnceNewDefaultVersionAvailable"
      }

    }
    embedding_model_deployment = {
      ada_embedding = {
        name                   = "ada-embedding"
        model_format           = "OpenAI"
        model_name             = "text-embedding-ada-002"
        model_version          = "2"
        sku_name               = "GlobalStandard"
        sku_capacity           = 100 #depends on existing quota
        rai_policy_name        = "Microsoft.DefaultV2"
        version_upgrade_option = "OnceNewDefaultVersionAvailable"
    } }
    diagnostic_settings_enabled  = true
    diagnostic_log_categories    = ["Audit", "RequestResponse", "Trace"]
    diagnostic_metric_categories = ["AllMetrics"]
    is_manual_connection         = false
    private_endpoints_enabled    = true
    tags = {
      cloud-platform = "Azure"
      app-name       = "gqea"
      host-group     = "nonprod"
      environment    = "nonprod"
      owner          = "gqea"
      CostCenter     = "Not_Defined"
      Project        = "Not_Defined"
      service-type   = "az-openai"
      Role           = "open ai"
    }
  }

  openai_language = {
    ai_language_enabled           = true
    kind                          = "OpenAI"
    sku_name                      = "S"
    public_network_access_enabled = false
    custom_subdomain_name         = "ai-languages-gqea"
    customer_managed_key          = false
    customer_managed_key_id       = null
    identity_client_id            = null
    role_assignment               = false
    identity = {
      type         = "SystemAssigned"
      identity_ids = null
    }
    network_acls = {
      default_action        = "Deny"
      ip_rules              = null
      virtual_network_rules = null
    }
    local_auth_enabled           = true
    diagnostic_settings_enabled  = true
    diagnostic_log_categories    = ["Audit", "RequestResponse", "Trace"]
    diagnostic_metric_categories = ["AllMetrics"]
    is_manual_connection         = false
    tags = {
      cloud-platform = "Azure"
      app-name       = "gqea"
      host-group     = "nonprod"
      environment    = "nonprod"
      owner          = "gqea"
      CostCenter     = "Not_Defined"
      Project        = "Not_Defined"
      service-type   = "az-cognitive"
      Role           = "open ai Language"
    }
  }

  udrs = {
    "gqea-udr" = {
      tags = {
        cloud-platform = "Azure"
        app-name       = "gqea"
        host-group     = "nonprod"
        environment    = "nonprod"
        owner          = "gqea"
        CostCenter     = "Not_Defined"
        Project        = "Not_Defined"
        service-type   = "az-route-table"
        Role           = "route table"
      }
      routes = {
        "default_route" = {
          address_prefix         = "0.0.0.0/0"
          next_hop_type          = "VirtualAppliance"
          next_hop_in_ip_address = "10.0.0.4"
        }
      }
    }
  }

  gqea_vm = {
    size                = "Standard_F16s_v2"
    admin_username      = "gqeavmadmin"
    secure_boot_enabled = true
    tags = {
      cloud-platform = "Azure"
      app-name       = "gqea"
      host-group     = "nonprod"
      environment    = "nonprod"
      owner          = "gqea"
      CostCenter     = "Not_Defined"
      Project        = "Not_Defined"
      service-type   = "az-vm"
      Role           = "virtual machine"
    }
    os_disk = {
      caching              = "ReadWrite"
      storage_account_type = "StandardSSD_LRS" # For E30 managed disk
      disk_size_gb         = 1024              # E30 = 1024 GB
    }
    source_image = {
      publisher = "MicrosoftWindowsServer"
      offer     = "WindowsServer"
      sku       = "2022-datacenter-azure-edition"
      version   = "latest"
    }
    vm_data_disks = [
      {
        name                 = "vmgqea01-datadisk"
        size_gb              = 1024
        storage_account_type = "StandardSSD_LRS"
        create_option        = "Empty"
        source_resource_id   = null
        encryption_set_id    = null
        lun                  = 0
        caching              = "ReadWrite"
      }
    ]

    metric_categories = ["AllMetrics"]
    log_categories    = []
  }

}



