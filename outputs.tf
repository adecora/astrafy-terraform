output "project_id" {
  description = "The created Google Cloud project ID."
  value       = google_project.astrafy_project.project_id
}

output "service_account_email" {
  description = "Email of the service account used by dbt."
  value       = google_service_account.dbt_account.email
}

output "dbt_service_account_keyfile" {
  description = "JSON keyfile for the dbt service account."
  value       = base64decode(google_service_account_key.dbt_key.private_key)
  sensitive   = true
}
