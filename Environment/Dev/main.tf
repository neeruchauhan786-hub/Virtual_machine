module "azurerm_resource_group" {
  source = "../../Modules/Resource_Group"
  rg_c   = var.rg_p
}
module "azurerm_virtual_network" {
  depends_on = [module.azurerm_resource_group]
  source     = "../../Modules/Virtual_Network"
  vnet_c     = var.vnet_p
}
module "azurerm_subnet" {
  depends_on = [module.azurerm_virtual_network]
  source = "../../Modules/Subnet_Network"
  snet_c = var.snet_p
}
module "azurerm_virtual_machine" {
  depends_on = [module.azurerm_subnet]
  source     = "../../Modules/Virtual_Machine"
  vm_c       = var.vm_p
}


