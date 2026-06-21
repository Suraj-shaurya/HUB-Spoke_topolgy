output "public_ip_ids" {
  description = "Map of key => Public IP resource ID."
  value       = { for k, v in azurerm_public_ip.this : k => v.id }
}

output "public_ip_addresses" {
  description = "Map of key => Public IP address (available after creation)."
  value       = { for k, v in azurerm_public_ip.this : k => v.ip_address }
}
