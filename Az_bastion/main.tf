provider "azurerm" {
  features {}
}

resource "azurerm_subnet" "bastion_subnet" {

  #depends_on = [azurerm_resource_group.rg1]
  for_each             = var.bastion_deployments
  name                 = "AzureBastionSubnet" ##mandatory
  resource_group_name  = each.value.resource_group_name
  virtual_network_name = each.value.virtual_network_name
  address_prefixes     = each.value.address_prefixes
}

resource "azurerm_public_ip" "bastion_pip" {
  #depends_on = [azurerm_resource_group.rg1]
  for_each            = var.bastion_deployments
  name                = "pip-${each.key}"
  location            = each.value.location
  resource_group_name = each.value.resource_group_name
  allocation_method   = "Static"
  sku                 = "Standard"
}

resource "azurerm_bastion_host" "bastionhost" {
  #depends_on = [azurerm_resource_group.rg1]
  for_each            = var.bastion_deployments
  name                = each.key
  location            = each.value.location
  resource_group_name = each.value.resource_group_name

  ip_configuration {
    name                 = "configuration" ##  mandatory
    subnet_id            = azurerm_subnet.bastion_subnet[each.key].id
    public_ip_address_id = azurerm_public_ip.bastion_pip[each.key].id
  }
}