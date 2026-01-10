variable "project_name" {
  description = "Project name"
  type        = string
}

variable "environment" {
  description = "Environment name"
  type        = string
}

variable "argocd_namespace" {
  description = "ArgoCD namespace"
  type        = string
}

variable "argocd_version" {
  description = "ArgoCD Helm chart version"
  type        = string
}

variable "github_repo" {
  description = "GitHub repository URL"
  type        = string
}

variable "environments" {
  description = "Deployment environments"
  type = list(object({
    name      = string
    auto_sync = bool
    namespace = string
  }))
}

variable "common_tags" {
  description = "Common tags"
  type        = map(string)
}
