resource "azurerm_resource_group" "rg" {
  name = "rg8888"
  location = "South India"
}
resource "azurerm_virtual_network" "vnet" {
  name                = "vnetwork"
  resource_group_name = azurerm_resource_group.rg.name
  location            = azurerm_resource_group.rg.location
  address_space       = ["10.0.0.0/16"]
}