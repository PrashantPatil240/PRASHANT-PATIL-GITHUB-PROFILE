# Environment stack: one subscription per environment, one Resource Group per workload.

terraform {
  required_version = ">= 1.5.0"

  required_providers {
    azurerm = {
      source  = "hashicorp/azurerm"
      version = "~> 3.100"
    }
  }

  backend "azurerm" {}
}

provider "azurerm" {
  features {}
  subscription_id = var.subscription_id
}

locals {
  environment = "prod"
}

variable "subscription_id" {
  type = string
}

variable "location" {
  type    = string
  default = "centralindia"
}

variable "contact_emails" {
  type = list(string)
}

variable "workloads" {
  description = "Map of workload name (hr, sales, ads, recruitment) to its settings."
  type = map(object({
    owner          = string
    cost_center    = string
    monthly_budget = number
    role_assignments = list(object({
      principal_id = string
      role         = string
    }))
  }))
}

module "workload" {
  for_each = var.workloads
  source   = "../../modules/resource-group-rbac"

  name     = "rg-${each.key}-${local.environment}"
  location = var.location
  tags = {
    environment = local.environment
    owner       = each.value.owner
    cost-center = each.value.cost_center
  }
  role_assignments = each.value.role_assignments
  monthly_budget   = each.value.monthly_budget
  contact_emails   = var.contact_emails
}

output "resource_group_ids" {
  value = { for k, m in module.workload : k => m.resource_group_id }
}
