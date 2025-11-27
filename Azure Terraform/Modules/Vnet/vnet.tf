resource "azurerm_virtual_network" "one" {
    for_each = var.vnet-config

  name                = "Vnet-${terraform.workspace}-${each.value.vnet-name}"
  address_space       = each.value.vnet-address-space
  location            = each.value.vnet-location
  resource_group_name = each.value.vnet-rg
}
