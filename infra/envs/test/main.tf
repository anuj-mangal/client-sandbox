terraform {
  required_providers {
    google = {
      source  = "hashicorp/google"
      version = "~> 6.0"
    }
  }
}

provider "google" {
  project = var.project_id
}

module "apis" {
  source = "../../modules/project-apis"

  project_id = var.project_id
  apis       = var.apis
}

module "data_buckets" {
  source = "../../modules/data-buckets"

  project_id = var.project_id
  env        = var.env
}

module "bigquery_datasets" {
  source = "../../modules/bigquery-datasets"

  project_id = var.project_id
  env        = var.env
}
