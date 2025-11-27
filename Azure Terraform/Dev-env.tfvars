rg_variables = {
  rg1 = {
    rg_name     = "hrvms"
    rg_location = "East US"
  }
  rg2 = {
    rg_name     = "bgc"
    rg_location = "West US"
  }
}


vnet-config = {
  vnet1 = {
    vnet-name          = "hrvms"
    vnet-address-space = "10.0.0.0/16"
  }

  vnet2 = {
    vnet-name          = "bgc"
    vnet-address-space = "172.0.0.0/16"
  }
}

subnet-config = {
  subnet1 = {
    subnet-name          = "hrvms"
    subnet-address-space = "10.0.1.0/24"
  }

  subnet2 = {
    subnet-name          = "bgc"
    subnet-address-space = "172.0.1.0/24"
  }
}