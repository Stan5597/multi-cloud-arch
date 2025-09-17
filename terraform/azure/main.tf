// Azure stack entry - extend per week (VNets, Policy, etc.)
terraform {
  required_providers { azurerm = { source = "hashicorp/azurerm" } }
}
provider "azurerm" { features {} }

variable "resource_group" {}
variable "location" { default = "eastus" }
variable "project_prefix" {}

resource "azurerm_resource_group" "rg" {
  name     = "${var.project_prefix}-rg"
  location = var.location
}

module "logs_account" {
  source         = "../modules/storage_bucket/azure"
  name           = "${var.project_prefix}logsacct"
  resource_group = azurerm_resource_group.rg.name
  location       = var.location
  tags           = { project = var.project_prefix, env = "lab" }
}

