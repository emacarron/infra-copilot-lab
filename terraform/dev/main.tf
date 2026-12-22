locals {
  resource_group_name  = "rg-${var.project_name}-${var.environment}"
  virtual_network_name = "vnet-${var.project_name}-${var.environment}"
  subnet_name          = "snet-${var.project_name}-${var.environment}"

  tags = merge(var.tags, {
    environment = var.environment
    managed_by  = "terraform"
  })
}

resource "azurerm_resource_group" "dev" {
  name     = local.resource_group_name
  location = var.location
  tags     = local.tags
}

resource "azurerm_virtual_network" "dev" {
  name                = local.virtual_network_name
  address_space       = var.virtual_network_address_space
  location            = azurerm_resource_group.dev.location
  resource_group_name = azurerm_resource_group.dev.name
  tags                = local.tags
}

resource "azurerm_subnet" "dev" {
  name                 = local.subnet_name
  address_prefixes     = var.subnet_address_prefixes
  resource_group_name  = azurerm_resource_group.dev.name
  virtual_network_name = azurerm_virtual_network.dev.name
}
