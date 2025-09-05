provider "azurerm" {
  features {
    resource_group {
      prevent_deletion_if_contains_resources = false
  }
  }
}

resource "azurerm_resource_group" "main" {
  name     = "${var.env_prefix}-rg03"
  location = "westeurope"
}

module "network" {
  source              = "../../modules/network" # Path to the module
  vnet_name           = "${var.env_prefix}-vnet"
  address_space       = ["10.0.0.0/16"]
  subnet_names        = ["${var.env_prefix}-web-subnet", "${var.env_prefix}-app-subnet"]
  subnet_prefixes     = ["10.0.1.0/24", "10.0.2.0/24"]
  location            = azurerm_resource_group.main.location
  resource_group_name = azurerm_resource_group.main.name
}

module "vm" {
  source              = "../../modules/vm" # Path to the VM module
  vm_name             = "${var.env_prefix}-vm-web"
  resource_group_name = azurerm_resource_group.main.name
  location            = azurerm_resource_group.main.location
  subnet_id           = module.network.subnet_ids[0] # Deploying to the web-subnet
  ssh_public_key      = var.ssh_public_key_path
  private_key_path    = var.ssh_private_key_path
}