terraform {
  backend "gcs" {
    bucket = "client-sandbox-test-tfstate"
    prefix = "terraform/state"
  }
}
