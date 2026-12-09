variable "name" {
  description = "Resource Group name, for example rg-sales-dev."
  type        = string
}

variable "location" {
  type    = string
  default = "centralindia"
}

variable "tags" {
  description = "Must contain environment, owner and cost-center (enforced by Azure Policy in the FinOps repo)."
  type        = map(string)
}

variable "role_assignments" {
  description = "Scoped RBAC assignments for this Resource Group."
  type = list(object({
    principal_id = string
    role         = string
  }))
  default = []
}

variable "monthly_budget" {
  description = "Monthly budget amount. 0 disables the budget."
  type        = number
  default     = 0
}

variable "budget_start_date" {
  description = "First day of a month, RFC3339, for example 2026-01-01T00:00:00Z."
  type        = string
  default     = "2026-01-01T00:00:00Z"
}

variable "contact_emails" {
  type    = list(string)
  default = []
}
