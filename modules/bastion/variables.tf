variable "bastions" {
  description = "Map of Bastion hosts. Uses keys to look up RG, subnet, and public IP."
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

variable "resource_group_names" {
  description = "Map of rg_key => resource group name."
  type        = map(string)
}

variable "subnet_ids" {
  description = "Nested map of vnet_key => { subnet_key => subnet_id }."
  type        = map(map(string))
}

variable "public_ip_ids" {
  description = "Map of pip_key => public IP resource ID."
  type        = map(string)
}
