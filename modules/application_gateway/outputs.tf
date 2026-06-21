output "app_gateway_ids" {
  description = "Map of key => Application Gateway resource ID."
  value       = { for k, v in azurerm_application_gateway.this : k => v.id }
}

output "backend_pool_ids" {
  description = "Map of key => backend address pool ID (first pool per gateway)."
  value = {
    for k, v in azurerm_application_gateway.this : k => one(v.backend_address_pool).id
  }
}

output "backend_pool_names" {
  description = "Map of key => backend address pool name."
  value = {
    for k, v in azurerm_application_gateway.this : k => one(v.backend_address_pool).name
  }
}
