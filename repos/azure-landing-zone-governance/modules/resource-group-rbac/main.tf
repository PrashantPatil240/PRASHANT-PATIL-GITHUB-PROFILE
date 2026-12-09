terraform {
  required_providers {
    azurerm = {
      source  = "hashicorp/azurerm"
      version = "~> 3.100"
    }
  }
}

data "azurerm_subscription" "current" {}

resource "azurerm_resource_group" "this" {
  name     = var.name
  location = var.location
  tags     = var.tags
}

# Least privilege: one role assignment per (principal, role), scoped to this RG only.
resource "azurerm_role_assignment" "this" {
  for_each             = { for r in var.role_assignments : "${r.principal_id}-${r.role}" => r }
  scope                = azurerm_resource_group.this.id
  role_definition_name = each.value.role
  principal_id         = each.value.principal_id
}

# FinOps: monthly budget with forecast and actual alerts.
resource "azurerm_consumption_budget_resource_group" "this" {
  count             = var.monthly_budget > 0 ? 1 : 0
  name              = "budget-${var.name}"
  resource_group_id = azurerm_resource_group.this.id
  amount            = var.monthly_budget
  time_grain        = "Monthly"

  time_period {
    start_date = var.budget_start_date
  }

  notification {
    enabled        = true
    threshold      = 80
    threshold_type = "Forecasted"
    operator       = "GreaterThan"
    contact_emails = var.contact_emails
  }

  notification {
    enabled        = true
    threshold      = 100
    threshold_type = "Actual"
    operator       = "GreaterThan"
    contact_emails = var.contact_emails
  }
}
