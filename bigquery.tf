resource "google_bigquery_dataset" "datasets" {
  for_each = toset(["staging", "datamart"])

  project                         = google_project.astrafy_project.project_id
  dataset_id                      = each.value
  location                        = var.bigquery_location
  delete_contents_on_destroy      = true
  default_table_expiration_ms     = 30 * 24 * 60 * 60 * 1000 # 30 days
  default_partition_expiration_ms = 30 * 24 * 60 * 60 * 1000 # 30 days

  depends_on = [time_sleep.wait_for_services]
}