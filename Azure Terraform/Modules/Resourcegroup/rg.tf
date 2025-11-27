resource "azurerm_resource_group" "one"{
  for_each = var.rg_variables

    name = "RG-${terraform.workspace}-${each.value.rg_name}"
    location = each.value.rg_location
}
