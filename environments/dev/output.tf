output "resource_group_name" {
  description = "The name of the main resource group."
  value       = azurerm_resource_group.main.name
}

output "virtual_network_id" {
  description = "The ID of the virtual network created by the network module."
  value       = module.network.vnet_id
}

output "application_subnet_id" {
  description = "The ID of the application subnet. Useful for deploying VMs."
  # module.network.subnet_ids is a list. We access the second element (index 1).
  value       = module.network.subnet_ids[1]
}

output "web_subnet_id" {
  description = "The ID of the web subnet. Useful for deploying VMs or load balancers."
  # We access the first element (index 0).
  value       = module.network.subnet_ids[0]
}