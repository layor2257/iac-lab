# modules/vm/outputs.tf

output "public_ip_address" {
  description = "The public IP address of the VM."
  value       = azurerm_public_ip.main.ip_address
}

output "vm_id" {
  description = "The ID of the virtual machine."
  value       = azurerm_linux_virtual_machine.main.id
}