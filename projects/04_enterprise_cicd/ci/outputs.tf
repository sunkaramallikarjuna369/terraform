output "codebuild_project_name" {
  description = "CodeBuild project name"
  value       = aws_codebuild_project.main.name
}

output "codebuild_project_arn" {
  description = "CodeBuild project ARN"
  value       = aws_codebuild_project.main.arn
}

output "artifacts_bucket" {
  description = "Artifacts S3 bucket"
  value       = aws_s3_bucket.artifacts.id
}

output "codebuild_role_arn" {
  description = "CodeBuild IAM role ARN"
  value       = aws_iam_role.codebuild.arn
}

output "webhook_url" {
  description = "CodeBuild webhook URL"
  value       = aws_codebuild_webhook.main.payload_url
  sensitive   = true
}
