nsgs = {

  web = {
    name                = "web-nsg"
    location            = "eastus"
    resource_group_name = "res-rg1"

    security_rules = {

      allow_http = {
        priority               = 100
        direction              = "Inbound"
        access                 = "Allow"
        protocol               = "Tcp"
        destination_port_range = "80"
      }

      allow_https = {
        priority               = 110
        direction              = "Inbound"
        access                 = "Allow"
        protocol               = "Tcp"
        destination_port_range = "443"
      }
    }
  }

  app = {
    name                = "app-nsg"
    location            = "eastus"
    resource_group_name = "res-rg1"

    security_rules = {

      allow_8080 = {
        priority               = 100
        direction              = "Inbound"
        access                 = "Allow"
        protocol               = "Tcp"
        destination_port_range = "8080"
      }

      allow_8443 = {
        priority               = 110
        direction              = "Inbound"
        access                 = "Allow"
        protocol               = "Tcp"
        destination_port_range = "8443"
      }
    }
  }
}