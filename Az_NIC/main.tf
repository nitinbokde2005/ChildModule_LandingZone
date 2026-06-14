provider "azurerm" {
  features {}
}

resource "azurerm_subnet" "subnets" {
  # depends_on          = [azurerm_virtual_network.vnets]
  for_each             = var.subnets
  name                 = each.value.name
  resource_group_name  = each.value.resource_group_name
  virtual_network_name = each.value.virtual_network_name
  address_prefixes     = each.value.address_prefixes

}

resource "azurerm_network_interface" "nics" {
  #depend_on=
  for_each            = var.nics
  name                = each.value.name
  location            = each.value.location
  resource_group_name = each.value.resource_group_name

  ip_configuration {
    name                          = "internal"
    subnet_id                     = azurerm_subnet.subnets[each.value.ip_configuration.subnet_key].id   ##imp
    #subnet_id                     = azurerm_subnet.subnets[each.key].id   ## this ie wrong
    #subnet_id                     = azurerm_subnet.subnets[each.value.subnet_key].id   ## ok
    private_ip_address_allocation = "Dynamic"
  }
}