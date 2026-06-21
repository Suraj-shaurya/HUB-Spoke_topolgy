output "vm_ids" {
  description = "Map of key => VM resource ID."
  value       = { for k, v in azurerm_linux_virtual_machine.this : k => v.id }
}

output "vm_private_ips" {
  description = "Map of key => VM private IP address."
  value       = { for k, v in azurerm_linux_virtual_machine.this : k => v.private_ip_address }
}

output "nic_ids" {
  description = "Map of key => NIC resource ID (needed for App Gateway backend association)."
  value       = { for k, v in azurerm_network_interface.this : k => v.id }
}
