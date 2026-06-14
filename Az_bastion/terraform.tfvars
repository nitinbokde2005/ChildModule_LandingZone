bastion_deployments = {
  "bastion-dev" = {
    resource_group_name  = "res-rg1"
    location             = "eastus"
    virtual_network_name = "vnet-dev-core"
    address_prefixes     = ["10.0.10.0/24"]
    sku                  = "Basic" # "Basic" or "Standard"
  }
  # "bastion-prod" = {
  #   resource_group_name  = "rg-prod-networking"
  #   location             = "East US 2"
  #   vnet_name            = "vnet-prod-core"
  #   subnet_address_space = ["10.1.100.0/26"]
  #   sku                  = "Standard"
  # }
}