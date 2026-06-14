provider "azurerm" {
    features{
    }
}

resource "azurerm_resource_group" "rg1"{
    for_each = var.res-gp
    name = each.value.name
    location = each.value.location
}