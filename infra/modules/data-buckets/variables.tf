variable "project_id" {
  description = "GCP project ID to create the buckets in"
  type        = string
}

variable "env" {
  description = "Environment name used in bucket naming (dev, test, prod)"
  type        = string
}

variable "location" {
  description = "GCS bucket location"
  type        = string
  default     = "US"
}
