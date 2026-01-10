output "codebuild_project_name" {
  description = "CodeBuild project name"
  value       = module.ci.codebuild_project_name
}

output "codebuild_project_arn" {
  description = "CodeBuild project ARN"
  value       = module.ci.codebuild_project_arn
}

output "aws_ecr_repository_url" {
  description = "AWS ECR repository URL"
  value       = module.artifacts.ecr_repository_url
}

output "azure_acr_login_server" {
  description = "Azure ACR login server"
  value       = module.artifacts.acr_login_server
}

output "gcp_artifact_registry" {
  description = "GCP Artifact Registry URL"
  value       = module.artifacts.artifact_registry_url
}

output "argocd_namespace" {
  description = "ArgoCD namespace"
  value       = module.gitops.argocd_namespace
}

output "cicd_summary" {
  description = "CI/CD infrastructure summary"
  value = {
    ci = {
      aws_codebuild = module.ci.codebuild_project_name
    }
    artifacts = {
      aws_ecr   = module.artifacts.ecr_repository_url
      azure_acr = module.artifacts.acr_login_server
      gcp_gar   = module.artifacts.artifact_registry_url
    }
    gitops = {
      argocd_namespace = module.gitops.argocd_namespace
      environments     = var.environments[*].name
    }
  }
}
