terraform {
  required_providers {
    azurerm = {
      source  = "hashicorp/azurerm"
      version = "~> 4.0"
    }
    random = {
      source  = "hashicorp/random"
      version = "~> 3.6"
    }
  }
}

provider "azurerm" {
  features {}
}

locals {
  # "Parrot Palace" -> "parrot-palace"
  wing_slug = lower(replace(var.wing_name, " ", "-"))

  tags = {
    owner = var.owner
    wing  = var.wing_name
  }
}

# The wing: a resource group named after the wing
resource "azurerm_resource_group" "wing" {
  name     = "rg-${local.wing_slug}"
  location = var.location
  tags     = merge(local.tags, { cleaned_by = "zulfa" })
}

# Random suffix so the storage account name is unique in the world
resource "random_string" "suffix" {
  length  = 6
  upper   = false
  special = false
}

# The pantry: a storage account that serves a static website
resource "azurerm_storage_account" "pantry" {
  name                     = "wing${random_string.suffix.result}"
  resource_group_name      = azurerm_resource_group.wing.name
  location                 = azurerm_resource_group.wing.location
  account_tier             = "Standard"
  account_replication_type = "LRS"
  tags                     = local.tags

  static_website {
    index_document = "index.html"
  }
}

# The welcome board: index.html in the special $web container
resource "azurerm_storage_blob" "welcome" {
  name                   = "index.html"
  storage_account_name   = azurerm_storage_account.pantry.name
  storage_container_name = "$web"
  type                   = "Block"
  content_type           = "text/html"
  source_content         = <<-HTML
    <meta charset="utf-8">
    <h1>Welcome to ${var.wing_name}! 🐾</h1>
    <p>Owner: ${var.owner}</p>
    <p>Guests (${length(var.guests)}): ${join(", ", var.guests)}</p>
  HTML
}
