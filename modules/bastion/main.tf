resource "azurerm_bastion_host" "this" {
  for_each = var.bastions

  name                = each.value.name
  location            = each.value.location
  resource_group_name = var.resource_group_names[each.value.resource_group_key]
  sku                 = each.value.sku
  tags                = each.value.tags

  ip_configuration {
    name                 = "${each.value.name}-ipconfig"
    subnet_id            = var.subnet_ids[each.value.vnet_key][each.value.subnet_key]
    public_ip_address_id = var.public_ip_ids[each.value.public_ip_key]
  }
}
