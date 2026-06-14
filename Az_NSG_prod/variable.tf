variable "nsgs" {
  type = map(object({
    name                = string
    location            = string
    resource_group_name = string

    security_rules = map(object({
      priority               = number
      direction              = string
      access                 = string
      protocol               = string
      destination_port_range = string
    }))
  }))
}