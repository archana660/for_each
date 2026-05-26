resource "azurerm_resource_group" "rg" {
  for_each = {
    
    name = var.rg(each.key)
    location = var.rg(each.value)
  }

  name     = each.key
  location = each.value
}





# resource "azurerm_resource_group" "dev" {
#     for_each = toset([ "rg-spinach", "rg-ram", "rg-sanjay", 
#     "rg-ram", "rg-lauki"])

#     name = each.key
#     location = "westus"

# }

# resource "azurerm_storage_account" "devstorage" {
#     name = "mytaxicabdriverstorage"
#     resource_group_name = azurerm_resource_group.dev.name
#     location = azurerm_resource_group.dev.location
#     account_replication_type = "LRS"
#     account_tier = "Standard"

# }