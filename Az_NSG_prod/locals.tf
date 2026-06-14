locals {

  nsg_rules = merge([

    for nsg_key, nsg in var.nsgs : {

      for rule_name, rule in nsg.security_rules :

      "${nsg_key}-${rule_name}" => {

        rule_name              = rule_name
        priority               = rule.priority
        direction              = rule.direction
        access                 = rule.access
        protocol               = rule.protocol
        destination_port_range = rule.destination_port_range

        nsg_name            = nsg.name
        resource_group_name = nsg.resource_group_name
      }
    }

  ]...)
}