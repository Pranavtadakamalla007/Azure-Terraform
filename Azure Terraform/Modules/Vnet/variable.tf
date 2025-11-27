variable vnet-config{
    type = map(object({
        vnet-name = string
        vnet-address-space = list(string)
        vnet-rg = string
        vnet-location =string
    }))
}







