output "enabled_apis" {
  description = "APIs enabled on the project by this module"
  value       = [for s in google_project_service.apis : s.service]
}
