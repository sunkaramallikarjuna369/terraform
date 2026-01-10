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

variable "azure_location" {
  description = "Azure location"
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

variable "common_labels" {
  description = "Common labels for GCP"
  type        = map(string)
}
