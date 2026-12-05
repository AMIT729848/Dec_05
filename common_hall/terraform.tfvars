resource_groups = {
  rg1 = {
    rg_name     = "rg-prod-03"
    rg_location = "East US"
  }

  rg2 = {
    rg_name     = "rg-prod-04"
    rg_location = "East US"
  }

}
vnet_groups = {
  vnet1 = {
    vnet_name           = "vnet_prod_03"
    address_space       = ["10.128.0.0/16"]
    location            = "East US"
    resource_group_name = "rg-prod-03"
  }

  vnet2 = {
    vnet_name           = "vnet_prod_04"
    address_space       = ["10.143.0.0/16"]
    location            = "East US"
    resource_group_name = "rg-prod-03"
  }
}


storages = {
  sg1 = {
    storage_account_name     = "stgprod03"
    resource_group_name      = "rg-prod-03"
    location                 = "East US"
    account_tier             = "Standard"
    account_replication_type = "LRS"
  }

  sg2 = {
    storage_account_name     = "stgprod04"
    resource_group_name      = "rg-prod-03"
    location                 = "East US"
    account_tier             = "Standard"
    account_replication_type = "LRS"
  }
}

subnet_groups = {
  snet1 = {
    name                 = "subnet-frontend"
    resource_group_name  = "rg-prod-03"
    virtual_network_name = "vnet_prod_03"
    address_prefixes     = ["10.128.1.0/24"]
  }
  snet2 = {
    name                 = "subnet-backend"
    resource_group_name  = "rg-prod-03"
    virtual_network_name = "vnet_prod_03"
    address_prefixes     = ["10.128.2.0/24"]
  }
  snet3 = {
    name                 = "subnet-database"
    resource_group_name  = "rg-prod-03"
    virtual_network_name = "vnet_prod_03"
    address_prefixes     = ["10.128.3.0/24"]
  }

}