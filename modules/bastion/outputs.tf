output "bastion_ids" {
  description = "Map of key => Bastion host resource ID."
  value       = { for k, v in azurerm_bastion_host.this : k => v.id }
}

output "bastion_dns_names" {
  description = "Map of key => Bastion host DNS name."
  value       = { for k, v in azurerm_bastion_host.this : k => v.dns_name }
}
