variable "root_management_group_id" {
  description = "Resource id of the Tenant Root Group: /providers/Microsoft.Management/managementGroups/<tenant-id>"
  type        = string
}

variable "hr_subscription_ids" {
  description = "Subscription ids placed directly under the HR management group (for example Rangoli)."
  type        = list(string)
  default     = []
}

variable "recruitment_subscription_ids" {
  description = "Subscription ids placed under the Recruitment HR Team management group."
  type        = list(string)
  default     = []
}

variable "sales_subscription_ids" {
  description = "Subscription ids placed under the Sales management group (Sales and Ads)."
  type        = list(string)
  default     = []
}
