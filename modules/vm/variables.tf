variable "vms" {
  description = "Map of Linux VMs. Uses keys to look up RG and subnet. NGINX installed via cloud-init."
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

variable "resource_group_names" {
  description = "Map of rg_key => resource group name."
  type        = map(string)
}

variable "subnet_ids" {
  description = "Nested map of vnet_key => { subnet_key => subnet_id }."
  type        = map(map(string))
}
