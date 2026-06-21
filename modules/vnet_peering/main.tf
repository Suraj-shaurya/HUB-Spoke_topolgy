resource "azurerm_virtual_network_peering" "this" {
  for_each = var.peerings

  name                      = each.value.name
  resource_group_name       = var.resource_group_names[each.value.resource_group_key]
  virtual_network_name      = var.vnet_names[each.value.vnet_key]
  remote_virtual_network_id = var.vnet_ids[each.value.remote_vnet_key]
  allow_forwarded_traffic   = each.value.allow_forwarded_traffic
  allow_gateway_transit     = each.value.allow_gateway_transit
  use_remote_gateways       = each.value.use_remote_gateways
}
