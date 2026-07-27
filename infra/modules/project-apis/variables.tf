variable "project_id" {
  description = "GCP project ID to enable APIs on"
  type        = string
}

variable "apis" {
  description = "List of API service names to enable on the project"
  type        = list(string)
}
