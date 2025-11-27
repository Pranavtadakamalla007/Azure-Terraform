variable subnet-config{
    type = map(object({
        subnet-name = string
        subnet-address-space = list(string)
        rg-name = string
        vnet-name = string
    }))
}