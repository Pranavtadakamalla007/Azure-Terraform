output virtual_network_name{
    value = {for k,v in azurerm_virtual_network.one : k=> v.name}
}