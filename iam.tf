# Generate BigQuery credentials for the dbt service account
# From: https://docs.getdbt.com/guides/bigquery?step=4&version=2
resource "google_service_account" "dbt_account" {
  project      = google_project.astrafy_project.project_id
  account_id   = "dbt-user"
  display_name = "dbt BigQuery service account"

  depends_on = [google_project_service.required_services["iam.googleapis.com"]]
}

# Grant the dbt service account the necessary BigQuery roles
resource "google_project_iam_member" "job_user" {
  project = google_project.astrafy_project.project_id
  role    = "roles/bigquery.jobUser"
  member  = google_service_account.dbt_account.member

  depends_on = [google_project_service.required_services["bigquery.googleapis.com"]]
}

resource "google_bigquery_dataset_iam_member" "data_editor" {
  for_each = google_bigquery_dataset.datasets

  project    = each.value.project
  dataset_id = each.value.dataset_id
  role       = "roles/bigquery.dataEditor"
  member     = google_service_account.dbt_account.member
}

resource "google_service_account_iam_member" "local_impersonation" {
  service_account_id = google_service_account.dbt_account.name
  role               = "roles/iam.serviceAccountTokenCreator"
  member             = var.local_impersonation_member
}