# Tenant-wide stack: Management Group hierarchy. Applied once, not per environment.

terraform {
  required_version = ">= 1.5.0"

  required_providers {
    azurerm = {
      source  = "hashicorp/azurerm"
      version = "~> 3.100"
    }
  }

  # Partial backend: pass the values with  terraform init -backend-config=backend.hcl
  backend "azurerm" {}
}

provider "azurerm" {
  features {}
}

variable "tenant_id" {
  type = string
}

variable "hr_subscription_ids" {
  type    = list(string)
  default = []
}

variable "recruitment_subscription_ids" {
  type    = list(string)
  default = []
}

variable "sales_subscription_ids" {
  type    = list(string)
  default = []
}

module "management_groups" {
  source                       = "../../modules/management-groups"
  root_management_group_id     = "/providers/Microsoft.Management/managementGroups/${var.tenant_id}"
  hr_subscription_ids          = var.hr_subscription_ids
  recruitment_subscription_ids = var.recruitment_subscription_ids
  sales_subscription_ids       = var.sales_subscription_ids
}
