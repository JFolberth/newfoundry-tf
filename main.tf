terraform {
  required_version = ">= 1.5.0"

  required_providers {
    azapi = {
      source  = "azure/azapi"
      version = ">= 2.0.0"
    }
  }
}

provider "azapi" {
  skip_provider_registration = false
}

# ---------------------------------------------------------------------------
# Resource Group
# ---------------------------------------------------------------------------
resource "azapi_resource" "resource_group" {
  type     = "Microsoft.Resources/resourceGroups@2024-03-01"
  name     = var.resource_group_name
  location = var.location
}

# ---------------------------------------------------------------------------
# AI Foundry (Cognitive Services) Account
#
# New Foundry Portal Experience constraints:
#   - kind must be "AIServices"
#   - allowProjectManagement must be true
#   - customSubDomainName is required
#   - No custom domain / private endpoint support in the new portal
#   - Region must support the new Foundry experience (e.g. northcentralus)
# ---------------------------------------------------------------------------
resource "azapi_resource" "foundry_account" {
  type      = "Microsoft.CognitiveServices/accounts@2025-06-01"
  parent_id = azapi_resource.resource_group.id
  name      = var.account_name
  location  = var.location

  identity {
    type = "SystemAssigned"
  }

  body = {
    kind = "AIServices"
    properties = {
      allowProjectManagement = true
      customSubDomainName    = var.account_name
    }
    sku = {
      name = var.sku_name
    }
  }

  schema_validation_enabled = false
  response_export_values    = ["*"]
}

# ---------------------------------------------------------------------------
# Default Project
# ---------------------------------------------------------------------------
resource "azapi_resource" "default_project" {
  type      = "Microsoft.CognitiveServices/accounts/projects@2025-06-01"
  parent_id = azapi_resource.foundry_account.id
  name      = var.project_name
  location  = var.location

  identity {
    type = "SystemAssigned"
  }

  body = {
    properties = {
      displayName = var.project_display_name
      description = var.project_description
    }
  }

  schema_validation_enabled = false
  response_export_values    = ["*"]
}
