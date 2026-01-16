resource "azurerm_container_registry" "acr" {
  for_each = var.acr_name
  name                = each.value.name
  resource_group_name = each.value.resource_group_name
  location            = each.value.location
  sku                 = "Premium"
  admin_enabled       = false
  
  georeplications {
    location                = "East US"
    zone_redundancy_enabled = true
    tags                    = each.value.tags
  }
  georeplications {
    location                = "North Europe"
    zone_redundancy_enabled = true
    tags                    = each.value.tags
  }
}