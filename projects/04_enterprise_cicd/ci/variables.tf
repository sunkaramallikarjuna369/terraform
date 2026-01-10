variable "project_name" {
  description = "Project name"
  type        = string
}

variable "environment" {
  description = "Environment name"
  type        = string
}

variable "aws_region" {
  description = "AWS region"
  type        = string
}

variable "github_repo" {
  description = "GitHub repository URL"
  type        = string
}

variable "github_branch" {
  description = "GitHub branch"
  type        = string
}

variable "build_timeout" {
  description = "Build timeout in minutes"
  type        = number
}

variable "compute_type" {
  description = "CodeBuild compute type"
  type        = string
}

variable "common_tags" {
  description = "Common tags"
  type        = map(string)
}
