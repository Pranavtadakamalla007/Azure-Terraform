resource "azurerm_network_interface" "one" {

  for_each = var.vm_variables

  name                = "Nic-${terraform.workspace}-${each.value.nic_name}"
  location            = each.value.vm_location
  resource_group_name = each.value.rg_name

  ip_configuration {
    name                          = "internal"
    subnet_id                     = each.value.subnet_id
    private_ip_address_allocation = "Dynamic"
  }
}

resource "azurerm_linux_virtual_machine" "one" {

  for_each = var.vm_variables

  name                = "VM_${terraform.workspace}_${each.value.vm_name}"
  resource_group_name = each.value.rg_name
  location            = each.value.vm_location
  size                = each.value.vm_size
  admin_username      = each.value.vm_username
  network_interface_ids = [
    azurerm_network_interface.one[each.key].id,
  ]

  os_disk {
    caching              = "ReadWrite"
    storage_account_type = "Standard_LRS"
  }

  source_image_reference {
    publisher = "Canonical"
    offer     = "UbuntuServer"
    sku       = "18.04-LTS"
    version   = "latest"
  }

}