subnets = {
  subnet1 = {
    name                 = "Frontend-subnet1"
    resource_group_name  = "res-rg1"
    virtual_network_name = "vnet1"
    address_prefixes     = ["10.0.1.0/24"]
  }
    subnet2 = {
    name                 = "backebd-subnet1"
    resource_group_name  = "res-rg1"
    virtual_network_name = "vnet1"
    address_prefixes     = ["10.0.2.0/24"]
  }
}