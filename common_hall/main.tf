module "rg" {
  source = "../azurerm_resource_group"
  rgs    = var.resource_groups

}

module "storage_account" {
  source           = "../azurerm_storage_group"
  storage_accounts = var.storages
  depends_on       = [module.rg]

}

module "vnet" {
  source     = "../azurerm_vnet_group"
  vnets      = var.vnet_groups
  depends_on = [module.rg]

}

module "subnet_group" {
  source     = "../azurerm_subnet_group"
  subnets    = var.subnet_groups
  depends_on = [module.vnet]
}

