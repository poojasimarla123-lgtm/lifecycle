resource "azurerm_resource_group" "liferg" {
    name="lifecycleRG"
    location = "eastus"
    lifecycle {
      ignore_changes = [tags]
    }
    
  
}

resource "azurerm_virtual_network" "hubvnet" {
  name="hubvnet"
  resource_group_name = azurerm_resource_group.liferg.name
  location = azurerm_resource_group.liferg.location
  address_space = ["10.1.0.0/16"]

}

resource "azurerm_subnet" "hubsubnet" {
  name="hubsubnet"
  virtual_network_name = azurerm_virtual_network.hubvnet.name
  resource_group_name = azurerm_resource_group.liferg.name
  address_prefixes = ["10.1.1.0/24"]
  lifecycle {
    #create_before_destroy = true
    #prevent_destroy = true
    
  }
}