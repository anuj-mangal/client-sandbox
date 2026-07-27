variable "project_id" {
  description = "GCP project ID to create the datasets in"
  type        = string
}

variable "env" {
  description = "Environment name used in dataset naming (dev, test, prod)"
  type        = string
}

variable "location" {
  description = "BigQuery dataset location"
  type        = string
  default     = "US"
}

variable "layers" {
  description = "Data layers, each becomes its own dataset"
  type        = list(string)
  default     = ["staging", "curated", "data_products"]
}
