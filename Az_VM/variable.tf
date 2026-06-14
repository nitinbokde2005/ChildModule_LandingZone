variable "resource_groups" {
  type = map(object({
    name     = string
    location = string
  }))
}

variable "vnets" {
  type = map(object({
    name          = string
    address_space = list(string)
    rg_key        = string
  }))
}

variable "subnets" {
  type = map(object({
    name             = string
    vnet_key         = string
    address_prefixes = list(string)
  }))
}

variable "nics" {
  type = map(object({
    name       = string
    subnet_key = string
  }))
}

variable "vms" {
  type = map(object({
    name    = string
    nic_key = string
    vm_size = string

    admin_username = string
    admin_password = string

    publisher = string
    offer     = string
    sku       = string
    version   = string

    os_disk_name      = string
    managed_disk_type = string
  }))
}