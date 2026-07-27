resource "google_bigquery_dataset" "layer" {
  for_each   = toset(var.layers)

  project    = var.project_id
  dataset_id = "client_sandbox_${var.env}_${each.value}"
  location   = var.location
}
