################################################################################
# Resource Groups
################################################################################
variable "resource_groups" {
  description = "Map of resource groups. Key is a logical name used to reference RGs in other variables."
  type = map(object({
    name     = string
    location = string
    tags     = optional(map(string), {})
  }))
}

################################################################################
# Virtual Networks
################################################################################
variable "vnets" {
  description = "Map of VNets. Subnets are nested inside each VNet and created via dynamic block."
  type = map(object({
    name               = string
    location           = string
    resource_group_key = string
    address_space      = list(string)
    tags               = optional(map(string), {})
    subnets = optional(map(object({
      name             = string
      address_prefixes = list(string)
      security_group   = optional(string, "")
    })), {})
  }))
}

################################################################################
# Public IP Addresses
################################################################################
variable "public_ips" {
  description = "Map of Public IP addresses to create."
  type = map(object({
    name               = string
    location           = string
    resource_group_key = string
    allocation_method  = string
    sku                = string
    tags               = optional(map(string), {})
  }))
}

################################################################################
# Azure Bastion
################################################################################
variable "bastions" {
  description = "Map of Azure Bastion hosts. vnet_key + subnet_key locate the AzureBastionSubnet inside var.vnets."
  type = map(object({
    name               = string
    location           = string
    resource_group_key = string
    vnet_key           = string
    subnet_key         = string
    public_ip_key      = string
    sku                = optional(string, "Basic")
    tags               = optional(map(string), {})
  }))
}

################################################################################
# Application Gateway
################################################################################
variable "app_gateways" {
  description = "Map of Application Gateways. vnet_key + subnet_key locate the AppGatewaySubnet inside var.vnets."
  type = map(object({
    name               = string
    location           = string
    resource_group_key = string
    vnet_key           = string
    subnet_key         = string
    public_ip_key      = string
    sku_name           = string
    sku_tier           = string
    sku_capacity       = number
    frontend_port      = number
    backend_port       = number
    tags               = optional(map(string), {})
  }))
}

################################################################################
# VNet Peering
################################################################################
variable "vnet_peerings" {
  description = "Map of VNet peerings. Define both hub->spoke and spoke->hub directions."
  type = map(object({
    name                    = string
    resource_group_key      = string
    vnet_key                = string
    remote_vnet_key         = string
    allow_forwarded_traffic = optional(bool, true)
    allow_gateway_transit   = optional(bool, false)
    use_remote_gateways     = optional(bool, false)
  }))
}

################################################################################
# Virtual Machines
################################################################################
variable "vms" {
  description = "Map of Linux VMs. vnet_key + subnet_key locate the VM subnet inside var.vnets. NGINX installed via cloud-init."
  type = map(object({
    name                 = string
    location             = string
    resource_group_key   = string
    vnet_key             = string
    subnet_key           = string
    size                 = string
    admin_username = string
    admin_password = string
    os_disk_type   = optional(string, "Standard_LRS")
    image_publisher      = optional(string, "Canonical")
    image_offer          = optional(string, "0001-com-ubuntu-server-focal")
    image_sku            = optional(string, "20_04-lts-gen2")
    tags                 = optional(map(string), {})
  }))
}

################################################################################
# App Gateway ↔ VM Backend Associations
################################################################################
variable "vm_appgw_associations" {
  description = "Map linking spoke VMs to an App Gateway backend pool. vm_key and appgw_key must exist in var.vms and var.app_gateways respectively."
  type = map(object({
    vm_key    = string
    appgw_key = string
  }))
  default = {}
}
