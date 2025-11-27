rg_variables = {
  bgc = {
    rg_name     = "bgc"
    rg_location = "West US"
  }

  hrvms = {
    rg_name     = "hrvms"
    rg_location = "East US"
  }

}

vnet-config = {
  bgc = {
    vnet-name          = "bgc"
    vnet-address-space = ["10.0.0.0/16"]
  }

  hrvms = {
    vnet-name          = "hrvms"
    vnet-address-space = ["172.0.0.0/16"]
  }
}

subnet-config = {
  bgc = {
    subnet-name          = "bgc"
    subnet-address-space = ["10.0.1.0/24"]
  }

  hrvms = {
    subnet-name          = "hrvms"
    subnet-address-space = ["172.0.1.0/24"]
  }
}

vm_variables = {
  vm1 = {
    vm_name     = "bgc_frontend"
    nic_name    = "bgc_frontend"
    vm_size     = "Standard_F2"
    vm_username = "bgc-user1"
    rg_key      = "bgc"
  }

  vm2 = {
    vm_name     = "bgc_backend"
    nic_name    = "bgc_backend"
    vm_size     = "Standard_F2"
    vm_username = "bgc-user2"
    rg_key      = "bgc"
  }

  vm3 = {
    vm_name     = "Hrvms"
    nic_name    = "Hrvms"
    vm_size     = "Standard_F2"
    vm_username = "hrvms-user"
    rg_key      = "hrvms"
  }
}