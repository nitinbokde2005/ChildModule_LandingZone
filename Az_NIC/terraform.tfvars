subnets = {
  subnet1 = {
    name                 = "Frontend-subnet1"
    resource_group_name  = "res-rg1"
    virtual_network_name = "vnet1"
    address_prefixes     = ["10.0.1.0/24"]
  }

}


nics = {
  nics1 = {
    name                = "nic1"
    location            = "eastus"
    resource_group_name = "res-rg1"

        ip_configuration = {           ### imp
      subnet_key = "subnet1"
    }
  }
}

# nics = {
#   nic1 = {
#     name                = "nic1"
#     location            = "eastus"
#     resource_group_name = "res-rg1"
#     subnet_key          = "subnet1"
#   }
# }



























