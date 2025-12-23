resource "azurerm_resource_group" "test_rg96" {
  name     = "rg-new"
  location = "West US"

}

#   # Storage Account (IMPLICIT dependency on RG)
# resource "azurerm_storage_account" "projectstg" {
#   name                     = "storage123new"
#   resource_group_name      = azurerm_resource_group.test_rg.name
#   location                 = azurerm_resource_group.test_rg.location
#   account_tier             = "Standard"
#   account_replication_type = "LRS"
# }

# Storage Account (EXPLICIT dependency on RG)
resource "azurerm_storage_account" "storage_rg_ex" {
  depends_on = [ azurerm_resource_group.test_rg96 ]
  name                     = "storageex123"
  resource_group_name      = "rg-new"
  location                 = "West US"
  account_tier             = "Standard"
  account_replication_type = "GRS"

  tags = {
    environment = "staging"
  }
}

resource "azurerm_storage_container" "newcontainer" {
  name                  = "testcontainer"
  storage_account_id    = azurerm_storage_account.storage_rg_ex.id
  container_access_type = "private"
}


 
