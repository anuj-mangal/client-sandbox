resource "google_storage_bucket" "raw" {
  project                     = var.project_id
  name                         = "client-sandbox-${var.env}-raw"
  location                     = var.location
  uniform_bucket_level_access = true
}

resource "google_storage_bucket" "prepared" {
  project                     = var.project_id
  name                         = "client-sandbox-${var.env}-prepared"
  location                     = var.location
  uniform_bucket_level_access = true
}

