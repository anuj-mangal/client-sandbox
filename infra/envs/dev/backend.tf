terraform {
  backend "gcs" {
    bucket = "client-sandbox-dev-tfstate"
    prefix = "terraform/state"
  }
}
