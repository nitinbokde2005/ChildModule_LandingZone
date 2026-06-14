provider "azurerm" {
  features {}
}

###################################################
# Resource Group
###################################################

resource "azurerm_resource_group" "rgs" {

  for_each = var.resource_groups
  name     = each.value.name
  location = each.value.location
}

###################################################
# Virtual Network
###################################################

resource "azurerm_virtual_network" "vnets" {

  for_each            = var.vnets
  name                = each.value.name
  address_space       = each.value.address_space
  location            = azurerm_resource_group.rgs[each.value.rg_key].location
  resource_group_name = azurerm_resource_group.rgs[each.value.rg_key].name
}

###################################################
# Subnet
###################################################

resource "azurerm_subnet" "subnets" {

  for_each             = var.subnets
  name                 = each.value.name
  address_prefixes     = each.value.address_prefixes
  virtual_network_name = azurerm_virtual_network.vnets[each.value.vnet_key].name
  resource_group_name  = azurerm_resource_group.rgs[var.vnets[each.value.vnet_key].rg_key].name
}

###################################################
# Network Interface
###################################################

resource "azurerm_network_interface" "nics" {
  for_each            = var.nics
  name                = each.value.name
  location            = azurerm_resource_group.rgs[var.vnets[var.subnets[each.value.subnet_key].vnet_key].rg_key].location
  resource_group_name = azurerm_resource_group.rgs[var.vnets[var.subnets[each.value.subnet_key].vnet_key].rg_key].name

  ip_configuration {
    name                          = "internal"
    subnet_id                     = azurerm_subnet.subnets[each.value.subnet_key].id
    private_ip_address_allocation = "Dynamic"
  }
}

###################################################
# Virtual Machine
###################################################

resource "azurerm_virtual_machine" "vms" {
  for_each              = var.vms
  name                  = each.value.name
  location              = azurerm_network_interface.nics[each.value.nic_key].location
  resource_group_name   = azurerm_network_interface.nics[each.value.nic_key].resource_group_name
  network_interface_ids = [azurerm_network_interface.nics[each.value.nic_key].id]
  #network_interface_ids = "52ebc05a-68ca-46c4-8652-8c09bce2c3a1"
  vm_size = each.value.vm_size

  storage_image_reference {

    publisher = each.value.publisher
    offer     = each.value.offer
    sku       = each.value.sku
    version   = each.value.version
  }
  storage_os_disk {

    name              = each.value.os_disk_name
    caching           = "ReadWrite"
    create_option     = "FromImage"
    managed_disk_type = each.value.managed_disk_type
  }
  os_profile {

    computer_name  = each.value.name
    admin_username = each.value.admin_username
    admin_password = each.value.admin_password
  }
  os_profile_linux_config {

    disable_password_authentication = false
  }
  tags = {
    Environment = "Dev"
  }
}