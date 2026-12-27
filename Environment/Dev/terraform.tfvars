rg_p = {
  rg1 = {
    resource_group_name = "rgdev"
    location            = "eastus"
  }
}

vnet_p = {
  vnet1 = {
    vnet_name           = "devnet"
    location            = "eastus"
    resource_group_name = "rgdev"
    address_space       = ["10.0.0.0/16"]
  }
}

snet_p = {
  snet1 = {
    snet_name           = "devsnet"
    resource_group_name = "rgdev"
    vnet_name           = "devnet"
    address_prefixes    = ["10.0.1.0/24"]
  }
}

vm_p = {
  vnet1 = {
    snet_name           = "devsnet"
    vnet_name           = "devnet"
    resource_group_name = "rgdev"
    nicname             = "devnic"
    location            = "eastus"
    vm_name             = "devvm"
    admin_username      = "adminuser"
    admin_password      = "Password@1234"
    size                = "Standard_D2ns_v6"

  }
}