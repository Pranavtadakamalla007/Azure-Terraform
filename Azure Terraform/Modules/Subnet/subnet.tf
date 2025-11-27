resource "azurerm_subnet" "one" {
    for_each = var.subnet-config

  name                 = "Subnet-${terraform.workspace}-${each.value.subnet-name}"
  resource_group_name  = each.value.rg-name
  virtual_network_name = each.value.vnet-name
  address_prefixes     = each.value.subnet-address-space
}
