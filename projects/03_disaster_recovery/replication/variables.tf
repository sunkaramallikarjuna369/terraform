variable "project_name" {
  description = "Project name"
  type        = string
}

variable "environment" {
  description = "Environment name"
  type        = string
}

variable "primary_bucket_arn" {
  description = "Primary S3 bucket ARN"
  type        = string
}

variable "primary_bucket_id" {
  description = "Primary S3 bucket ID"
  type        = string
}

variable "dr_region" {
  description = "DR region"
  type        = string
}

variable "gcp_project_id" {
  description = "GCP project ID"
  type        = string
}

variable "gcp_region" {
  description = "GCP region"
  type        = string
}

variable "common_tags" {
  description = "Common tags"
  type        = map(string)
}
