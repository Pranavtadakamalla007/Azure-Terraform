terraform {
  required_providers {
    azurerm = {
      source  = "hashicorp/azurerm"
      version = "~> 3.0" # or the version you need
    }
  }
}

provider "azurerm" {
  features {}
}

module "resourcegroup" {
  source       = "./Modules/Resourcegroup/"
  rg_variables = var.rg_variables
}

module "vnet" {
  source = "./Modules/Vnet/"
  vnet-config = {
    for k, v in var.vnet-config : k => merge(v, {
      vnet-rg       = module.resourcegroup.rg_name[k]
      vnet-location = module.resourcegroup.rg_location[k]
    })
  }
  depends_on = [module.resourcegroup]
}

module "subnet" {
  source = "./Modules/Subnet"
  subnet-config = {
    for k, v in var.subnet-config : k => merge(v, {
      rg-name   = module.resourcegroup.rg_name[k]
      vnet-name = module.vnet.virtual_network_name[k]

    })
  }
  depends_on = [module.vnet]
}

module "Virtual-machine" {
  source = "./Modules/Virtual-Machine"

  vm_variables = {
    for k, v in var.vm_variables : k => merge(v, {
      subnet_id   = module.subnet.subnet_id[k],
      rg_name     = module.resourcegroup.rg_name[v.rg_key],
      vm_location = module.resourcegroup.rg_location[v.rg_key]
    })
  }

  depends_on = [module.subnet]
}
