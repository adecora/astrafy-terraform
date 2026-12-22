variable "project_name" {
  description = "The name of the Google Cloud project"
  type        = string
  default     = "Astrafy project"
}

variable "project_id" {
  description = "The ID of the Google Cloud project"
  type        = string
}

variable "billing_account" {
  description = "The billing account ID for the Google Cloud project"
  type        = string
}

variable "local_impersonation_member" {
  description = "IAM member allowed to impersonate the dbt service account locally (e.g. user:you@example.com)"
  type        = string
}

variable "bigquery_location" {
  description = "The location for BigQuery datasets"
  type        = string
  default     = "US"
}