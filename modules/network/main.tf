
resource "azurerm_virtual_network" "main" {
  name                = var.vnet_name
  location            = var.location
  resource_group_name = var.resource_group_name
  address_space       = var.address_space
}

resource "azurerm_subnet" "main" {
  count                = 2 # Create two subnets
  name                 = var.subnet_names[count.index]
  resource_group_name  = var.resource_group_name
  virtual_network_name = azurerm_virtual_network.main.name
  address_prefixes     = [var.subnet_prefixes[count.index]]
}


resource "azurerm_network_security_group" "web_sg" {
  name                = "${var.vnet_name}-web-nsg" # Using vnet_name for a unique prefix
  location            = var.location
  resource_group_name = var.resource_group_name
}

resource "azurerm_network_security_rule" "allow_http" {
  name                        = "AllowHTTPInbound"
  priority                    = 100
  direction                   = "Inbound"
  access                      = "Allow"
  protocol                    = "Tcp"
  source_port_range           = "*"
  destination_port_range      = "80"
  source_address_prefix       = "Internet"
  destination_address_prefix  = "*"
  network_security_group_name = azurerm_network_security_group.web_sg.name
  resource_group_name         = var.resource_group_name
}

# In modules/network/main.tf


resource "azurerm_network_security_rule" "allow_ssh" {
  name                        = "AllowSSHInbound"
  priority                    = 110 # A different priority from the HTTP rule
  direction                   = "Inbound"
  access                      = "Allow"
  protocol                    = "Tcp"
  source_port_range           = "*"
  destination_port_range      = "22" # This is the port for SSH
  source_address_prefix       = "Internet" # IMPORTANT: See security note below
  destination_address_prefix  = "*"
  network_security_group_name = azurerm_network_security_group.web_sg.name
  resource_group_name         = var.resource_group_name
}


resource "azurerm_subnet_network_security_group_association" "web_subnet_assoc" {
  subnet_id                 = azurerm_subnet.main[0].id # Attaching to the first subnet (web-subnet)
  network_security_group_id = azurerm_network_security_group.web_sg.id
}
