resource "azurerm_virtual_network" "this" {
  for_each = var.vnets

  name                = each.value.name
  location            = each.value.location
  resource_group_name = var.resource_group_names[each.value.resource_group_key]
  address_space       = each.value.address_space
  tags                = each.value.tags

  dynamic "subnet" {
    for_each = each.value.subnets
    content {
      name             = subnet.value.name
      address_prefixes = subnet.value.address_prefixes
      security_group   = subnet.value.security_group
    }
  }
}
