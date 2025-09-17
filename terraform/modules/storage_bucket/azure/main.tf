// modules/storage_bucket/azure/main.tf
terraform {
  required_providers { azurerm = { source = "hashicorp/azurerm" } }
}
provider "azurerm" { features {} }

variable "resource_group" {}
variable "name" {}
variable "location" { default = "eastus" }
variable "tags" { type = map(string) default = {} }

resource "azurerm_storage_account" "this" {
  name                     = var.name
  resource_group_name      = var.resource_group
  location                 = var.location
  account_tier             = "Standard"
  account_replication_type = "LRS"
  allow_blob_public_access = false
  tags = var.tags
}

output "account_name" { value = azurerm_storage_account.this.name }

