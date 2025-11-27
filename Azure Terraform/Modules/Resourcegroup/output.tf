output rg-id {
    value = {for k,v in azurerm_resource_group.one : k => v.id}
}

output rg_name {
    value = { for k,v in azurerm_resource_group.one : k => v.name}
}

output rg_location {
    value = { for k,v in azurerm_resource_group.one : k => v.location}
}