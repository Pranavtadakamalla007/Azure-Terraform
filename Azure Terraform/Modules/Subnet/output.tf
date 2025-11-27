output subnet_id {
    value = {for k,v in azurerm_subnet.one : k => v.id}
}