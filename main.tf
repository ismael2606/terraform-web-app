resource "azurerm_resource_group" "web" {
  name     = "my-web-app"
  location = "North Central US"
}

resource "azurerm_storage_account" "site" {
  name                     = "davisand"
  resource_group_name      = azurerm_resource_group.web.name
  location                 = azurerm_resource_group.web.location
  account_tier             = "Standard"
  account_replication_type = "LRS"
  allow_nested_items_to_be_public = false

}

resource "azurerm_storage_account_static_website" "site" {
  storage_account_id = azurerm_storage_account.site.id
  index_document     = "index.html"
  error_404_document = "404.html"

}
