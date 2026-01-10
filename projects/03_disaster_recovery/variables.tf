variable "project_name" {
  description = "Project name"
  type        = string
  default     = "dr-multicloud"
}

variable "environment" {
  description = "Environment name"
  type        = string
  default     = "production"
}

variable "aws_primary_region" {
  description = "AWS primary region"
  type        = string
  default     = "us-east-1"
}

variable "aws_dr_region" {
  description = "AWS DR region"
  type        = string
  default     = "us-west-2"
}

variable "azure_dr_location" {
  description = "Azure DR location"
  type        = string
  default     = "eastus"
}

variable "gcp_project_id" {
  description = "GCP project ID"
  type        = string
}

variable "gcp_region" {
  description = "GCP region for archive"
  type        = string
  default     = "us-central1"
}

variable "primary_vpc_cidr" {
  description = "Primary VPC CIDR"
  type        = string
  default     = "10.0.0.0/16"
}

variable "dr_vnet_cidr" {
  description = "DR VNet CIDR"
  type        = string
  default     = "10.1.0.0/16"
}

variable "db_instance_class" {
  description = "AWS RDS instance class"
  type        = string
  default     = "db.r5.large"
}

variable "azure_db_sku" {
  description = "Azure SQL SKU"
  type        = string
  default     = "S2"
}

variable "db_name" {
  description = "Database name"
  type        = string
  default     = "appdb"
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

variable "rto_minutes" {
  description = "Recovery Time Objective in minutes"
  type        = number
  default     = 15
}

variable "rpo_minutes" {
  description = "Recovery Point Objective in minutes"
  type        = number
  default     = 5
}

variable "domain_name" {
  description = "Domain name for DNS failover"
  type        = string
  default     = "example.com"
}
