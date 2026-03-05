inputs = {
  domain           = "gqea"           # Content Management System domain
  environment      = "nonprod"            # nonprodelopment environment
  location_code    = "frc"            # France Central
  number           = 01               # Instance number (becomes 01)
  default_location = "france central" # Default location for all resources

  resource_groups = {
    networking = {
      name = "rg-gqea-net-frc-01"
      tags = {
      cloud-platform = "Azure"
      app-name       = "gqea"
      host-group     = "nonprod"
      environment    = "nonprod"
      owner          = "gqea"
      CostCenter     = "Not_Defined"
      Project        = "Not_Defined"
      service-type   = "az-rg"
      Role           = "resource group"
      }
    },
    coreservices = {
      name = "rg-gqea-core-frc-01"
      tags = {
      cloud-platform = "Azure"
      app-name       = "gqea"
      host-group     = "nonprod"
      environment    = "nonprod"
      owner          = "gqea"
      CostCenter     = "Not_Defined"
      Project        = "Not_Defined"
      service-type   = "az-rg"
      Role           = "resource group"
      }
    }
    vm = {
      name = "rg-gqea-vm-frc-01"
      tags = {
      cloud-platform = "Azure"
      app-name       = "gqea"
      host-group     = "nonprod"
      environment    = "nonprod"
      owner          = "gqea"
      CostCenter     = "Not_Defined"
      Project        = "Not_Defined"
      service-type   = "az-rg"
      Role           = "resource group"
      }
    }
  }

  vnet = {
    address_space    = ["10.2.0.0/25"]
    resourcegroupkey = "networking"
    tags = {
      cloud-platform = "Azure"
      app-name       = "gqea"
      host-group     = "nonprod"
      environment    = "nonprod"
      owner          = "gqea"
      CostCenter     = "Not_Defined"
      Project        = "Not_Defined"
      service-type   = "az-vnet"
      Role           = "virtual network"
    }
  }

  subnets = {
    pe-subnet = {
      name             = "snet-gqea-pe-frc-01"
      address_prefix   = "10.2.0.0/26"
      resourcegroupkey = "networking"
    },
    vm-subnet = {
      name             = "snet-gqea-vm-frc-01"
      address_prefix   = "10.2.0.64/26"
      resourcegroupkey = "networking"
    }
  }

  network_watcher = {
    name             = "network-watcher-gqea-frc-01"
    resourcegroupkey = "networking"
    tags = {
      cloud-platform = "Azure"
      app-name       = "gqea"
      host-group     = "nonprod"
      environment    = "nonprod"
      owner          = "gqea"
      CostCenter     = "Not_Defined"
      Project        = "Not_Defined"
      service-type   = "az-networkwatcher"
      Role           = "network watcher"
    }
  }
}

