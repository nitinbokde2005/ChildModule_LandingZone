nsgs = {

  nsg1 = {
    name                = "web-nsg"
    location            = "eastus"
    resource_group_name = "res-rg1"

    security_rules = {
      allow_http = {
        priority = 100
        port     = 80
      }

      allow_https = {
        priority = 110
        port     = 443
      }
    }
  }

  #   nsg2 = {
  #     name                = "app-nsg"
  #     location            = "eastus"
  #     resource_group_name = "res-rg1"

  #     security_rules = {
  #       allow_8080 = {
  #         priority = 100
  #         port     = 8080
  #       }

  #       allow_8443 = {
  #         priority = 110
  #         port     = 8443
  #       }
  #     }
  #   }
}