variable "vnets" {
  description = "Map of VNets. Uses resource_group_key to look up from resource_group_names."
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

variable "resource_group_names" {
  description = "Map of rg_key => resource group name. Passed from resource_group module output."
  type        = map(string)
}
