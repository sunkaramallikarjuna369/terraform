output "ecr_repository_url" {
  description = "ECR repository URL"
  value       = aws_ecr_repository.main.repository_url
}

output "ecr_repository_arn" {
  description = "ECR repository ARN"
  value       = aws_ecr_repository.main.arn
}

output "acr_login_server" {
  description = "ACR login server"
  value       = azurerm_container_registry.main.login_server
}

output "acr_id" {
  description = "ACR ID"
  value       = azurerm_container_registry.main.id
}

output "artifact_registry_url" {
  description = "GCP Artifact Registry URL"
  value       = "${var.gcp_region}-docker.pkg.dev/${var.gcp_project_id}/${google_artifact_registry_repository.main.repository_id}"
}

output "artifact_registry_id" {
  description = "GCP Artifact Registry ID"
  value       = google_artifact_registry_repository.main.id
}
