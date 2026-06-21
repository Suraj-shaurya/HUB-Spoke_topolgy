module "resource_groups" {
  source          = "./modules/resource_group"
  resource_groups = var.resource_groups
}

module "vnets" {
  source               = "./modules/vnet"
  vnets                = var.vnets
  resource_group_names = module.resource_groups.resource_group_names
  depends_on           = [module.resource_groups]
}

module "public_ips" {
  source               = "./modules/public_ip"
  public_ips           = var.public_ips
  resource_group_names = module.resource_groups.resource_group_names
  depends_on           = [module.resource_groups]
}

module "bastion" {
  source               = "./modules/bastion"
  bastions             = var.bastions
  resource_group_names = module.resource_groups.resource_group_names
  subnet_ids           = module.vnets.subnet_ids
  public_ip_ids        = module.public_ips.public_ip_ids
  depends_on           = [module.vnets, module.public_ips]
}

module "application_gateway" {
  source               = "./modules/application_gateway"
  app_gateways         = var.app_gateways
  resource_group_names = module.resource_groups.resource_group_names
  subnet_ids           = module.vnets.subnet_ids
  public_ip_ids        = module.public_ips.public_ip_ids
  depends_on           = [module.vnets, module.public_ips]
}

module "vnet_peering" {
  source               = "./modules/vnet_peering"
  peerings             = var.vnet_peerings
  resource_group_names = module.resource_groups.resource_group_names
  vnet_names           = module.vnets.vnet_names
  vnet_ids             = module.vnets.vnet_ids
  depends_on           = [module.vnets]
}

module "vms" {
  source               = "./modules/vm"
  vms                  = var.vms
  resource_group_names = module.resource_groups.resource_group_names
  subnet_ids           = module.vnets.subnet_ids
  depends_on           = [module.vnets]
}

resource "azurerm_network_interface_application_gateway_backend_address_pool_association" "this" {
  for_each                = var.vm_appgw_associations
  network_interface_id    = module.vms.nic_ids[each.value.vm_key]
  ip_configuration_name   = "internal"
  backend_address_pool_id = module.application_gateway.backend_pool_ids[each.value.appgw_key]
  depends_on              = [module.vms, module.application_gateway]
}
