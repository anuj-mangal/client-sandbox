variable "project_id" {
  description = "GCP project ID for this environment"
  type        = string
}

variable "apis" {
  description = "List of API service names to enable on the project"
  type        = list(string)
}

variable "env" {
  description = "Environment name used in resource naming (dev, test, prod)"
  type        = string
}
