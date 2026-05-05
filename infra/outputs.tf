output "application_url" {
  description = "Local URL for the application after running the Docker container."
  value       = "http://localhost:${var.host_port}"
}

output "deployment_notes_file" {
  description = "Generated local file that represents infrastructure information."
  value       = local_file.deployment_notes.filename
}
