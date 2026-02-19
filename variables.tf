# ---------------------------------------------------------------------------
# Account variables
# ---------------------------------------------------------------------------
variable "resource_group_name" {
  description = "Name of the resource group to create."
  type        = string
}

variable "account_name" {
  description = "Name for the new Foundry (Cognitive Services) account."
  type        = string
}

variable "location" {
  description = "Azure region. Must support the New Foundry Portal Experience."
  type        = string
  default     = "eastus2"
}

variable "sku_name" {
  description = "SKU name for the account."
  type        = string
  default     = "S0"
}

# ---------------------------------------------------------------------------
# Project variables
# ---------------------------------------------------------------------------
variable "project_name" {
  description = "Name for the default project."
  type        = string
  default     = "test-project"
}

variable "project_display_name" {
  description = "Display name shown in the Foundry portal."
  type        = string
  default     = "test-project"
}

variable "project_description" {
  description = "Description for the default project."
  type        = string
  default     = "Default Foundry project"
}
