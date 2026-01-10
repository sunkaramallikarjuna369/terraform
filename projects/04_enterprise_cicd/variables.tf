variable "project_name" {
  description = "Project name"
  type        = string
  default     = "enterprise-cicd"
}

variable "environment" {
  description = "Environment name"
  type        = string
  default     = "production"
}

variable "aws_region" {
  description = "AWS region"
  type        = string
  default     = "us-east-1"
}

variable "azure_location" {
  description = "Azure location"
  type        = string
  default     = "eastus"
}

variable "gcp_project_id" {
  description = "GCP project ID"
  type        = string
}

variable "gcp_region" {
  description = "GCP region"
  type        = string
  default     = "us-central1"
}

variable "github_repo" {
  description = "GitHub repository URL"
  type        = string
}

variable "github_branch" {
  description = "GitHub branch to build"
  type        = string
  default     = "main"
}

variable "build_timeout" {
  description = "Build timeout in minutes"
  type        = number
  default     = 30
}

variable "compute_type" {
  description = "CodeBuild compute type"
  type        = string
  default     = "BUILD_GENERAL1_MEDIUM"
}

variable "argocd_namespace" {
  description = "ArgoCD namespace"
  type        = string
  default     = "argocd"
}

variable "argocd_version" {
  description = "ArgoCD Helm chart version"
  type        = string
  default     = "5.51.0"
}

variable "environments" {
  description = "Deployment environments"
  type = list(object({
    name        = string
    auto_sync   = bool
    namespace   = string
  }))
  default = [
    {
      name      = "dev"
      auto_sync = true
      namespace = "dev"
    },
    {
      name      = "staging"
      auto_sync = true
      namespace = "staging"
    },
    {
      name      = "production"
      auto_sync = false
      namespace = "production"
    }
  ]
}
