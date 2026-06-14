provider "azurerm" {
  features {}
}

resource "azurerm_network_security_group" "nsgs" {

  for_each = var.nsgs

  name                = each.value.name
  location            = each.value.location
  resource_group_name = each.value.resource_group_name

  dynamic "security_rule" {

    for_each = each.value.security_rules

    content {

      name     = security_rule.key
      priority = security_rule.value.priority

      direction = "Inbound"
      access    = "Allow"
      protocol  = "Tcp"

      source_port_range      = "*"
      destination_port_range = tostring(security_rule.value.port)  ##imp

      source_address_prefix      = "*"
      destination_address_prefix = "*"
    }
  }
}

# Better Production Approach

# Instead of embedding rules inside the NSG resource, many teams create rules as a separate resource:

# resource "azurerm_network_security_rule" "rules" {
#   for_each = local.flattened_rules

#   name                        = each.value.rule_name
#   priority                    = each.value.priority
#   destination_port_range      = each.value.port

#   network_security_group_name = each.value.nsg_name
#   resource_group_name         = each.value.rg_name
# }