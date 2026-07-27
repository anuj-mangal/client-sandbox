terraform {
  backend "gcs" {
    bucket = "client-sandbox-prod-tfstate"
    prefix = "terraform/state"
  }
}
