output "resource_group_name" {
  description = "Nombre del grupo de recursos."
  value       = azurerm_resource_group.dev.name
}

output "resource_group_id" {
  description = "ID del grupo de recursos."
  value       = azurerm_resource_group.dev.id
}

output "virtual_network_name" {
  description = "Nombre de la red virtual."
  value       = azurerm_virtual_network.dev.name
}

output "virtual_network_id" {
  description = "ID de la red virtual."
  value       = azurerm_virtual_network.dev.id
}

output "subnet_name" {
  description = "Nombre de la subred."
  value       = azurerm_subnet.dev.name
}

output "subnet_id" {
  description = "ID de la subred."
  value       = azurerm_subnet.dev.id
}
