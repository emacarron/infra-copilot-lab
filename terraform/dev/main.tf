locals {
  resource_group_name    = "rg-${var.project_name}-${var.environment}"
  virtual_network_name   = "vnet-${var.project_name}-${var.environment}"
  subnet_name            = "snet-${var.project_name}-${var.environment}"
  network_interface_name = "nic-${var.project_name}-${var.environment}"
  virtual_machine_name   = "vm-${var.project_name}-${var.environment}"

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

resource "azurerm_network_interface" "dev" {
  name                = local.network_interface_name
  location            = azurerm_resource_group.dev.location
  resource_group_name = azurerm_resource_group.dev.name
  tags                = local.tags

  ip_configuration {
    name                          = "internal"
    subnet_id                     = azurerm_subnet.dev.id
    private_ip_address_allocation = "Dynamic"
  }
}

resource "azurerm_linux_virtual_machine" "dev" {
  name                            = local.virtual_machine_name
  location                        = azurerm_resource_group.dev.location
  resource_group_name             = azurerm_resource_group.dev.name
  size                            = var.vm_size
  admin_username                  = var.vm_admin_username
  disable_password_authentication = true
  network_interface_ids           = [azurerm_network_interface.dev.id]
  tags                            = local.tags

  admin_ssh_key {
    username   = var.vm_admin_username
    public_key = var.vm_admin_ssh_public_key
  }

  os_disk {
    caching              = "ReadWrite"
    storage_account_type = "Standard_LRS"
  }

  source_image_reference {
    publisher = "Canonical"
    offer     = "0001-com-ubuntu-server-jammy"
    sku       = "22_04-lts-gen2"
    version   = "latest"
  }
}
