strg_acc = {
  strg_acc1 = {
    name                     = "strgtest11111"
    resource_group_name      = "rg-test1"
    location                 = "centralindia"
    account_tier             = "Standard"
    account_replication_type = "LRS"

  }
}

containers = {
  tfstate = {
    name            = "tfstate"
    storage_acc_key = "strg_acc1"
  }
}