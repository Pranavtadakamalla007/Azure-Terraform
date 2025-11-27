variable rg_variables {
    type = map(object({
        rg_name = string
        rg_location = string
    }))
}

variable vnet-config{
    type = map(object({
        vnet-name = string
        vnet-address-space = list(string)
    }))
}

variable subnet-config{
    type = map(object({
        subnet-name = string
        subnet-address-space = list(string)
    }))
}

variable vm_variables {
    type = map(object({
        vm_name = string
        nic_name = string
        vm_size = string
        vm_username = string
        rg_key = string
    }))
}

