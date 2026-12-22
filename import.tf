import {
  to = azurerm_resource_group.shed
  id = "/subscriptions/2626aa01-bb58-4bac-8698-b27dca460846/resourceGroups/rg-parrot-palace-shed"
}

resource "azurerm_resource_group" "shed" {
  name     = "rg-parrot-palace-shed"
  location = var.location
  tags     = local.tags
}
