variable "public_ips" {
  description = "Map of public IPs. Uses resource_group_key to look up from resource_group_names."
  type = map(object({
    name               = string
    location           = string
    resource_group_key = string
    allocation_method  = string
    sku                = string
    tags               = optional(map(string), {})
  }))
}

variable "resource_group_names" {
  description = "Map of rg_key => resource group name. Passed from resource_group module output."
  type        = map(string)
}
