resource "azurerm_application_gateway" "this" {
  for_each = var.app_gateways

  name                = each.value.name
  location            = each.value.location
  resource_group_name = var.resource_group_names[each.value.resource_group_key]
  tags                = each.value.tags

  sku {
    name     = each.value.sku_name
    tier     = each.value.sku_tier
    capacity = each.value.sku_capacity
  }

  gateway_ip_configuration {
    name      = "${each.value.name}-gwip"
    subnet_id = var.subnet_ids[each.value.vnet_key][each.value.subnet_key]
  }

  frontend_port {
    name = "${each.value.name}-feport"
    port = each.value.frontend_port
  }

  frontend_ip_configuration {
    name                 = "${each.value.name}-feip"
    public_ip_address_id = var.public_ip_ids[each.value.public_ip_key]
  }

  backend_address_pool {
    name = "${each.value.name}-beap"
  }

  backend_http_settings {
    name                  = "${each.value.name}-behttp"
    cookie_based_affinity = "Disabled"
    port                  = each.value.backend_port
    protocol              = "Http"
    request_timeout       = 60
  }

  http_listener {
    name                           = "${each.value.name}-httplstn"
    frontend_ip_configuration_name = "${each.value.name}-feip"
    frontend_port_name             = "${each.value.name}-feport"
    protocol                       = "Http"
  }

  request_routing_rule {
    name                       = "${each.value.name}-rqrt"
    rule_type                  = "Basic"
    priority                   = 100
    http_listener_name         = "${each.value.name}-httplstn"
    backend_address_pool_name  = "${each.value.name}-beap"
    backend_http_settings_name = "${each.value.name}-behttp"
  }
}
