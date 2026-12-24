# New Google Cloud Platform project
resource "google_project" "astrafy_project" {
  name            = var.project_name
  project_id      = var.project_id
  billing_account = var.billing_account
}

# Project-level resources
resource "google_project_service" "required_services" {
  for_each = toset([
    "iam.googleapis.com",
    "bigquery.googleapis.com",
    "bigquerystorage.googleapis.com"
  ])

  project            = google_project.astrafy_project.project_id
  service            = each.value
  disable_on_destroy = true
}

resource "time_sleep" "wait_for_services" {
  depends_on = [google_project_service.required_services]

  create_duration = "30s"
}