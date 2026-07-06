# Configure the Azure Provider
provider "azurerm" {
  features {}
}

# Create a Resource Group for Cloudcredits Infrastructure
resource "azurerm_resource_group" "rg" {
  name     = "cloudcredits-devops-rg"
  location = "East US"
}

# Create a Virtual Network
resource "azurerm_virtual_network" "vnet" {
  name                = "cloudcredits-vnet"
  address_space       = ["10.0.0.0/16"]
  location            = azurerm_resource_group.rg.location
  resource_group_name = azurerm_resource_group.rg.name
}
