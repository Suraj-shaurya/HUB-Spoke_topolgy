output "vnet_ids" {
  description = "Map of key => VNet ID."
  value       = { for k, v in azurerm_virtual_network.this : k => v.id }
}

output "vnet_names" {
  description = "Map of key => VNet name."
  value       = { for k, v in azurerm_virtual_network.this : k => v.name }
}

output "subnet_ids" {
  description = "Nested map: vnet_key => { subnet_logical_key => subnet_id }."
  value = {
    for vk, vnet in azurerm_virtual_network.this : vk => {
      for sk, sv in var.vnets[vk].subnets : sk => one([
        for s in vnet.subnet : s.id if s.name == sv.name
      ])
    }
  }
}
