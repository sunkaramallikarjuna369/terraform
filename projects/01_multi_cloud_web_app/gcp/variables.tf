variable "project_name" {
  description = "Project name"
  type        = string
}

variable "environment" {
  description = "Environment name"
  type        = string
}

variable "region" {
  description = "GCP region"
  type        = string
}

variable "zone" {
  description = "GCP zone"
  type        = string
}

variable "subnet_cidr" {
  description = "Subnet CIDR block"
  type        = string
}

variable "common_labels" {
  description = "Common labels for all resources"
  type        = map(string)
}

variable "machine_type" {
  description = "Machine type"
  type        = string
}

variable "instance_count" {
  description = "Number of instances"
  type        = number
}

variable "db_tier" {
  description = "Cloud SQL tier"
  type        = string
}

variable "db_name" {
  description = "Database name"
  type        = string
}

variable "db_username" {
  description = "Database username"
  type        = string
}

variable "db_password" {
  description = "Database password"
  type        = string
  sensitive   = true
}
