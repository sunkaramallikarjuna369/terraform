output "argocd_namespace" {
  description = "ArgoCD namespace"
  value       = kubernetes_namespace.argocd.metadata[0].name
}

output "argocd_release_name" {
  description = "ArgoCD Helm release name"
  value       = helm_release.argocd.name
}

output "argocd_release_status" {
  description = "ArgoCD Helm release status"
  value       = helm_release.argocd.status
}

output "environment_namespaces" {
  description = "Environment namespaces"
  value       = [for ns in kubernetes_namespace.environments : ns.metadata[0].name]
}

output "argocd_project_name" {
  description = "ArgoCD project name"
  value       = var.project_name
}
