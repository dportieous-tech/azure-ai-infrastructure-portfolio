resource "azurerm_resource_group" "ai_rg" {
  name     = "ai-portfolio-rg"
  location = "Denmark East"
}
resource "azurerm_storage_account" "storage" {
  name                     = "aiportfoliostorage01"
  resource_group_name      = azurerm_resource_group.ai_rg.name
  location                 = azurerm_resource_group.ai_rg.location
  account_tier             = "Standard"
  account_replication_type = "LRS"
}