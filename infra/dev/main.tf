provider "azurerm" {
  features {}
  subscription_id = var.subscription_id
}

module "resource_group" {
  source      = "../modules/resource_group"
  name        = var.project_name
  location    = var.location
}

module "storage_account" {
  source         = "../modules/storage_account"
  resource_group = module.resource_group.name
  location       = var.location
  name_prefix    = "projdadosap"  # <-- SEM traço
}


module "databricks_workspace" {
  source         = "../modules/databricks_workspace"
  resource_group = module.resource_group.name
  location       = var.location
  name_prefix    = var.project_name
}
