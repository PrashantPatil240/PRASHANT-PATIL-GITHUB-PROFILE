terraform {
  required_providers {
    azurerm = {
      source  = "hashicorp/azurerm"
      version = "~> 3.100"
    }
  }
}

# Tenant Root Group is created by Azure; its id equals the Entra ID tenant id.
# HR and Sales hang directly under it, Recruitment sits under HR.

resource "azurerm_management_group" "hr" {
  display_name               = "HR"
  parent_management_group_id = var.root_management_group_id
  subscription_ids           = var.hr_subscription_ids
}

resource "azurerm_management_group" "recruitment" {
  display_name               = "Recruitment HR Team"
  parent_management_group_id = azurerm_management_group.hr.id
  subscription_ids           = var.recruitment_subscription_ids
}

resource "azurerm_management_group" "sales" {
  display_name               = "Sales"
  parent_management_group_id = var.root_management_group_id
  subscription_ids           = var.sales_subscription_ids
}
