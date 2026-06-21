output "peering_ids" {
  description = "Map of key => VNet peering resource ID."
  value       = { for k, v in azurerm_virtual_network_peering.this : k => v.id }
}
