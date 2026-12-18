# Dynatrace on Azure – Managed Identity for monitoring read access

terraform {
  required_version = ">= 1.5.0"
  required_providers {
    azurerm = {
      source  = "hashicorp/azurerm"
      version = "~> 3.100"
    }
  }
}

provider "azurerm" {
  features {}
}

variable "project_name" {
  type    = string
  default = "citadel-dynatrace"
}

variable "location" {
  type    = string
  default = "eastus"
}

variable "resource_group_name" {
  type = string
}

variable "tags" {
  type    = map(string)
  default = {}
}

data "azurerm_resource_group" "this" {
  name = var.resource_group_name
}

resource "azurerm_user_assigned_identity" "dynatrace" {
  name                = "${var.project_name}-mi"
  location            = var.location
  resource_group_name = data.azurerm_resource_group.this.name
  tags                = var.tags
}

resource "azurerm_role_assignment" "reader" {
  scope                = data.azurerm_resource_group.this.id
  role_definition_name = "Reader"
  principal_id         = azurerm_user_assigned_identity.dynatrace.principal_id
}

output "managed_identity_id" {
  value = azurerm_user_assigned_identity.dynatrace.id
}

output "managed_identity_client_id" {
  value = azurerm_user_assigned_identity.dynatrace.client_id
}

output "notes" {
  value = <<-EOT
    Next steps:
    1. Attach this user-assigned identity to VMs or AKS as needed.
    2. Install OneAgent via Azure VM extension or Dynatrace Operator on AKS.
    3. Store API/PaaS tokens in Azure Key Vault; grant the identity get/list on secrets.
  EOT
}
