output "site_url" {
  # why: the storage account's static-website endpoint — Azure fills this in after creation

  value = azurerm_storage_account.site.primary_web_endpoint
}
