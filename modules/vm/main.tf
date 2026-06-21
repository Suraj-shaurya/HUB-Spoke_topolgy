resource "azurerm_network_interface" "this" {
  for_each = var.vms

  name                = "${each.value.name}-nic"
  location            = each.value.location
  resource_group_name = var.resource_group_names[each.value.resource_group_key]
  tags                = each.value.tags

  ip_configuration {
    name                          = "internal"
    subnet_id                     = var.subnet_ids[each.value.vnet_key][each.value.subnet_key]
    private_ip_address_allocation = "Dynamic"
  }
}

resource "azurerm_linux_virtual_machine" "this" {
  for_each = var.vms

  name                = each.value.name
  location            = each.value.location
  resource_group_name = var.resource_group_names[each.value.resource_group_key]
  size                            = each.value.size
  admin_username                  = each.value.admin_username
  admin_password                  = each.value.admin_password
  disable_password_authentication = false
  tags                            = each.value.tags

  network_interface_ids = [
    azurerm_network_interface.this[each.key].id
  ]

  os_disk {
    caching              = "ReadWrite"
    storage_account_type = each.value.os_disk_type
  }

  source_image_reference {
    publisher = each.value.image_publisher
    offer     = each.value.image_offer
    sku       = each.value.image_sku
    version   = "latest"
  }

  custom_data = base64encode(<<-CLOUDINIT
    #!/bin/bash
    apt-get update -y
    apt-get install -y nginx
    systemctl enable nginx
    systemctl start nginx
  CLOUDINIT
  )
}
