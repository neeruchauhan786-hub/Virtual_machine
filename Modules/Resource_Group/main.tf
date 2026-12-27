resource "azurerm_resource_group" "rgblock" {
    for_each = var.rg_c
    name = each.value.resource_group_name
    location=each.value.location
  }

  