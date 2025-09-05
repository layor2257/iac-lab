output "vnet_id" {
  description = "The ID of the virtual network."
  value       = azurerm_virtual_network.main.id
}

output "subnet_ids" {
  description = "A list of the subnet IDs."
  # This uses a "splat" expression to get the id from every subnet created by the 'count'
  value       = azurerm_subnet.main.*.id
}

output "subnet_names" {
  description = "A list of the subnet names."
  value       = azurerm_subnet.main.*.name
}