# Datadog on Azure – Managed Identity for Azure integration + agent hosts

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
  default = "citadel-datadog"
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

resource "azurerm_user_assigned_identity" "datadog" {
  name                = "${var.project_name}-mi"
  location            = var.location
  resource_group_name = data.azurerm_resource_group.this.name
  tags                = var.tags
}

resource "azurerm_role_assignment" "reader" {
  scope                = data.azurerm_resource_group.this.id
  role_definition_name = "Reader"
  principal_id         = azurerm_user_assigned_identity.datadog.principal_id
}

resource "azurerm_role_assignment" "monitoring_reader" {
  scope                = data.azurerm_resource_group.this.id
  role_definition_name = "Monitoring Reader"
  principal_id         = azurerm_user_assigned_identity.datadog.principal_id
}

output "managed_identity_client_id" {
  value = azurerm_user_assigned_identity.datadog.client_id
}

output "managed_identity_principal_id" {
  value = azurerm_user_assigned_identity.datadog.principal_id
}

output "notes" {
  value = <<-EOT
    For Datadog Azure integration you may also create an App Registration
    and grant subscription-level reader roles. Store client secret in Key Vault.
    Install Datadog Agent on VMs/AKS with DD_API_KEY from Key Vault.
  EOT
}
