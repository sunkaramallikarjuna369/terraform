variable "project_name" {
  description = "Project name"
  type        = string
  default     = "multicloud-webapp"
}

variable "environment" {
  description = "Environment name"
  type        = string
  default     = "production"

  validation {
    condition     = contains(["development", "staging", "production"], var.environment)
    error_message = "Environment must be development, staging, or production."
  }
}

variable "aws_primary_region" {
  description = "AWS primary region"
  type        = string
  default     = "us-east-1"
}

variable "aws_secondary_region" {
  description = "AWS secondary region"
  type        = string
  default     = "us-west-2"
}

variable "azure_primary_location" {
  description = "Azure primary location"
  type        = string
  default     = "eastus"
}

variable "azure_secondary_location" {
  description = "Azure secondary location"
  type        = string
  default     = "westeurope"
}

variable "gcp_project_id" {
  description = "GCP project ID"
  type        = string
}

variable "gcp_primary_region" {
  description = "GCP primary region"
  type        = string
  default     = "us-central1"
}

variable "gcp_primary_zone" {
  description = "GCP primary zone"
  type        = string
  default     = "us-central1-a"
}

variable "gcp_secondary_region" {
  description = "GCP secondary region"
  type        = string
  default     = "europe-west1"
}

variable "aws_instance_type" {
  description = "AWS EC2 instance type"
  type        = string
  default     = "t3.medium"
}

variable "azure_vm_size" {
  description = "Azure VM size"
  type        = string
  default     = "Standard_D2s_v3"
}

variable "gcp_machine_type" {
  description = "GCP machine type"
  type        = string
  default     = "e2-medium"
}

variable "min_instances" {
  description = "Minimum number of instances"
  type        = number
  default     = 2
}

variable "max_instances" {
  description = "Maximum number of instances"
  type        = number
  default     = 10
}

variable "desired_instances" {
  description = "Desired number of instances"
  type        = number
  default     = 3
}

variable "aws_db_instance_class" {
  description = "AWS RDS instance class"
  type        = string
  default     = "db.r5.large"
}

variable "azure_db_sku" {
  description = "Azure SQL SKU"
  type        = string
  default     = "S2"
}

variable "gcp_db_tier" {
  description = "GCP Cloud SQL tier"
  type        = string
  default     = "db-custom-2-4096"
}

variable "db_name" {
  description = "Database name"
  type        = string
  default     = "webapp"
}

variable "db_username" {
  description = "Database username"
  type        = string
  default     = "admin"
}

variable "db_password" {
  description = "Database password"
  type        = string
  sensitive   = true
}

variable "domain_name" {
  description = "Domain name for the application"
  type        = string
  default     = "example.com"
}
