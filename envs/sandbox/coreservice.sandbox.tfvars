inputs = {
  domain                  = "gqea"           # Content Management System domain
  environment             = "sbx"            # sbxelopment environment
  location_code           = "frc"            # France Central
  instance_number         = 01               # Instance number (becomes 01)
  default_location        = "france central" # Default location for all resources
  resource_prefix         = "gqea"

  mgmt_subscription_id    = "bffb7cf3-e4c8-470b-9489-dd85cd5fd78d"
  conn_subscription_id     = "bffb7cf3-e4c8-470b-9489-dd85cd5fd78d"
  foundation_subscription_id     = "bffb7cf3-e4c8-470b-9489-dd85cd5fd78d"
  log_analytics_workspace_name = "law-mgmt-sbx-frc-01"
  log_analytics_workspace_resource_group_name   = "rg-mgmt-core-sbx-frc-01"
  gqea_vnet_name = "vnet-gqea-sbx-frc-01"
  dns_zone_rg ="rg-conn-hub-dns-sbx-frc-01"
  rsv_name = "rsv-mgmt-sbx-frc-01"
  rsv_resource_group_name = "rg-mgmt-core-sbx-frc-01"
  vm_backup_policy_name = "vm-policy"

  resource_groups = {
    networking = {
      name = "rg-gqea-net-sbx-frc-01"
    }
    coreservices = {
      name = "rg-gqea-core-sbx-frc-01"
    }
    vm = {
      name = "rg-gqea-vm-sbx-frc-01"
    }
  }

  gqea_subnet = {
    "pe-subnet" = {
      name             = "snet-gqea-pe-sbx-frc-01"
    }
    "vm-subnet" = {
      name             = "snet-gqea-vm-sbx-frc-01"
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
  }

  nsgs = {
    "gqea-nsg" = {
      tags = {
        cloud-platform = "Azure"
        app-name       = "gqea"
        host-group     = "sandbox"
        environment    = "sandbox"
        owner          = "gqea"
        CostCenter     = "Not_Defined"
        Project        = "Not_Defined"
        service-type   = "NSG"
        Role           = "Network Security Groups"
      }
      security_rules = {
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
        "Allow-SSH-Inbound" = {
          direction                  = "Inbound"
          access                     = "Allow"
          priority                   = 130
          protocol                   = "Tcp"
          source_port_range          = "*"
          destination_port_range     = "22"
          source_address_prefix      = "*"
          destination_address_prefix = "*"
        }
        "Allow-SSH-Outbound" = {
          direction                  = "Outbound"
          access                     = "Allow"
          priority                   = 130
          protocol                   = "Tcp"
          source_port_range          = "*"
          destination_port_range     = "22"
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
    account_tier             = "Standard"
    account_replication_type = "LRS"
    account_kind             = "StorageV2"
    access_tier              = "Hot"
    is_manual_connection          = false
    public_network_access_enabled = false
    log_categories                = []
    metric_categories             = ["Transaction"]
    tags = {
      cloud-platform = "Azure"
      app-name       = "gquea"
      host-group     = "sandbox"
      environment    = "sandbox"
      owner          = "gqea"
      CostCenter     = "Not_Defined"
      Project        = "Not_Defined"
      service-type   = "az-storage"
      Role           = "Storage Account"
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
      app-name       = "gquea"
      host-group     = "sandbox"
      environment    = "sandbox"
      owner          = "gqea"
      CostCenter     = "Not_Defined"
      Project        = "Not_Defined"
      service-type   = "az-cosmosDB"
      Role           = "MongoDB"
    }
  }

  openai_account = {
    kind                          = "OpenAI"
    sku_name                      = "S0"
    public_network_access_enabled = false
    custom_subdomain_name         = "cgsvc-gqea-sbx1"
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
    local_auth_enabled = false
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
        sku_capacity           = 40  #current support capacity 40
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
      app-name       = "gquea"
      host-group     = "sandbox"
      environment    = "sandbox"
      owner          = "gqea"
      CostCenter     = "Not_Defined"
      Project        = "Not_Defined"
      service-type   = "az-openai"
      Role           = "Open AI"
    }
  }

  openai_language = {
    ai_language_enabled           = true
    kind                          = "OpenAI"
    sku_name                      = "S"
    public_network_access_enabled = false
    custom_subdomain_name         = "ai-lang-gqea-sbx1"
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
    local_auth_enabled           = false
    diagnostic_settings_enabled  = true
    diagnostic_log_categories    = ["Audit", "RequestResponse", "Trace"]
    diagnostic_metric_categories = ["AllMetrics"]
    is_manual_connection         = false
    tags = {
      cloud-platform = "Azure"
      app-name       = "gquea"
      host-group     = "sandbox"
      environment    = "sandbox"
      owner          = "gqea"
      CostCenter     = "Not_Defined"
      Project        = "Not_Defined"
      service-type   = "az-cognitive"
      Role           = "Open AI Language"
    }
  }

  udrs = {
    "gqea-udr" = {
      tags = {
        cloud-platform = "Azure"
        app-name       = "gquea"
        host-group     = "sandbox"
        environment    = "sandbox"
        owner          = "gqea"
        CostCenter     = "Not_Defined"
        Project        = "Not_Defined"
        service-type   = "az-route-table"
        Role           = "Open AI"
      }
      routes = {
        "default_route" = {
          address_prefix = "0.0.0.0/0"
          next_hop_type  = "VirtualAppliance"
          next_hop_in_ip_address = "10.0.0.4"
      }
    }
  }}

  gqea_vm = {
    size           = "Standard_F16s_v2" # 16 vCPUs, 32GB RAM
    admin_username = "gqeadmin"
    tags = {
      cloud-platform = "Azure"
      app-name       = "gquea"
      host-group     = "sandbox"
      environment    = "sandbox"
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
      sku       = "2019-Datacenter"
      version   = "latest"
    }

    metric_categories         = ["AllMetrics"]
    log_categories            = []
  }

}


