# modules/vm/variables.tf
variable "vm_name" { type = string }
variable "resource_group_name" { type = string }
variable "location" { type = string }
variable "subnet_id" { type = string }
variable "admin_username" { default = "adminuser" }
variable "ssh_public_key" {
  type        = string
  description = "The public SSH key to be used for authentication."
}
variable "private_key_path" {
  type        = string
  description = "The local path to the private SSH key for running Ansible."
}