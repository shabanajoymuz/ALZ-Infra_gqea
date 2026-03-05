inputs = {
  domain           = "gqea"           # Content Management System domain
  environment      = "sbx"            # sbxelopment environment
  location_code    = "frc"            # France Central
  number           = 01               # Instance number (becomes 01)
  default_location = "france central" # Default location for all resources

  resource_groups = {
    networking = {
      name = "rg-gqea-net-sbx-frc-01"
      tags = {
        environment = "sbx"
        owner       = "gqea"
        CostCenter  = "Not_Defined"
        Project     = "Not_Defined"
        Role        = "Resource Group"
      }
    },
    coreservices = {
      name = "rg-gqea-core-sbx-frc-01"
      tags = {
        environment = "sbx"
        owner       = "gqea"
        CostCenter  = "Not_Defined"
        Project     = "Not_Defined"
        Role        = "Resource Group"
      }
    }
    vm = {
      name = "rg-gqea-vm-sbx-frc-01"
      tags = {
        environment = "sbx"
        owner       = "gqea"
        CostCenter  = "Not_Defined"
        Project     = "Not_Defined"
        Role        = "Resource Group"
      }
    }
  }

  vnet = {
    address_space    = ["10.2.0.0/25"]
    resourcegroupkey = "networking"
    tags = {
      environment = "sbx"
      owner       = "gqea"
      CostCenter  = "Not_Defined"
      Project     = "Not_Defined"
      Role        = "VNet"
    }
  }

  subnets = {
    pe-subnet = {
      name             = "snet-gqea-pe-sbx-frc-01"
      address_prefix   = "10.2.0.0/26"
      resourcegroupkey = "networking"
    },
    vm-subnet = {
      name             = "snet-gqea-vm-sbx-frc-01"
      address_prefix   = "10.2.0.64/26"
      resourcegroupkey = "networking"
    }
  }

  network_watcher = {
    name             = "network-watcher-gqea-sbx-frc-01"
    resourcegroupkey = "networking"
    tags = {
      environment = "sbx"
      owner       = "gqea"
      CostCenter  = "Not_Defined"
      Project     = "Not_Defined"
      Role        = "Network Watcher"
    }
  }
}

