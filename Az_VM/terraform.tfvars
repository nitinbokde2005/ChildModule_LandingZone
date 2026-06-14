resource_groups = {

  rg1 = {
    name     = "tfvmex-rg"
    location = "central india"
  }

}

vnets = {

  vnet1 = {
    name          = "tfvmex-vnet"
    address_space = ["10.0.0.0/16"]
    rg_key        = "rg1"
  }

}

subnets = {

  subnet1 = {
    name             = "internal"
    vnet_key         = "vnet1"
    address_prefixes = ["10.0.2.0/24"]
  }

}

nics = {

  nic1 = {
    name       = "tfvmex-nic"
    subnet_key = "subnet1"
  }

}

vms = {

  vm1 = {

    name    = "tfvmex-vm"
    nic_key = "nic1"

    vm_size = "Standard_D2s_v3"

    admin_username = "testadmin"
    admin_password = "Password1234!"

    publisher = "Canonical"
    offer     = "ubuntu-24_04-lts"
    sku       = "ubuntu-pro"
    version   = "latest"


    os_disk_name      = "myosdisk1"
    managed_disk_type = "Standard_LRS"
  }

}