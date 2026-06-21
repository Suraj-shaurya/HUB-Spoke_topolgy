################################################################################
# Network
################################################################################
output "hub_vnet_id" {
  description = "Hub VNet resource ID."
  value       = module.vnets.vnet_ids["hub"]
}

output "spoke_vnet_id" {
  description = "Spoke VNet resource ID."
  value       = module.vnets.vnet_ids["spoke"]
}



output "vnet_peering_ids" {
  description = "VNet peering IDs for both directions."
  value       = module.vnet_peering.peering_ids
}

################################################################################
# Hub Resources
################################################################################
output "appgw_public_ip_address" {
  description = "Public IP address assigned to the Application Gateway."
  value       = module.public_ips.public_ip_addresses["appgw"]
}

output "bastion_public_ip_address" {
  description = "Public IP address assigned to Azure Bastion."
  value       = module.public_ips.public_ip_addresses["bastion"]
}

output "application_gateway_ids" {
  description = "Application Gateway resource IDs."
  value       = module.application_gateway.app_gateway_ids
}

output "bastion_ids" {
  description = "Azure Bastion resource IDs."
  value       = module.bastion.bastion_ids
}

output "bastion_dns_names" {
  description = "Azure Bastion host DNS names."
  value       = module.bastion.bastion_dns_names
}

################################################################################
# Spoke Resources
################################################################################
output "vm_ids" {
  description = "Spoke VM resource IDs."
  value       = module.vms.vm_ids
}

output "vm_private_ips" {
  description = "Spoke VM private IP addresses (use Bastion to connect)."
  value       = module.vms.vm_private_ips
}
