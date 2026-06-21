variable "peerings" {
  description = "Map of VNet peerings. Uses keys to look up RG, VNet name, and remote VNet ID."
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

variable "resource_group_names" {
  description = "Map of rg_key => resource group name."
  type        = map(string)
}

variable "vnet_names" {
  description = "Map of vnet_key => VNet name."
  type        = map(string)
}

variable "vnet_ids" {
  description = "Map of vnet_key => VNet resource ID."
  type        = map(string)
}
