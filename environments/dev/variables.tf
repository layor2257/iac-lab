variable "env_prefix" {
  type    = string
  default = "dev"
}

variable "ssh_public_key_path" {
  description = "Path to the public SSH key file (e.g., ~/.ssh/id_rsa.pub)."
  type        = string
}

variable "ssh_private_key_path" {
  description = "Path to the private SSH key file (e.g., ~/.ssh/id_rsa)."
  type        = string
}
