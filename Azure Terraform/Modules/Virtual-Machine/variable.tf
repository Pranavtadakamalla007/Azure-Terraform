variable vm_variables {
    type = map(object({
        vm_name = string
        nic_name = string
        subnet_id = string
        vm_size = string
        vm_username = string
        rg_key = string
        rg_name = string
        vm_location = string
    }))
}

