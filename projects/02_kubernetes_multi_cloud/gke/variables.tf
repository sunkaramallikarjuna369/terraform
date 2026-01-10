variable "project_name" {
  description = "Project name"
  type        = string
}

variable "environment" {
  description = "Environment name"
  type        = string
}

variable "project_id" {
  description = "GCP project ID"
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
  description = "Subnet CIDR"
  type        = string
}

variable "pods_cidr" {
  description = "Pods CIDR"
  type        = string
}

variable "services_cidr" {
  description = "Services CIDR"
  type        = string
}

variable "kubernetes_version" {
  description = "Kubernetes version"
  type        = string
}

variable "machine_type" {
  description = "Machine type"
  type        = string
}

variable "node_count" {
  description = "Node count"
  type        = number
}

variable "node_min_count" {
  description = "Minimum node count"
  type        = number
}

variable "node_max_count" {
  description = "Maximum node count"
  type        = number
}

variable "enable_preemptible" {
  description = "Enable preemptible nodes"
  type        = bool
}

variable "common_labels" {
  description = "Common labels"
  type        = map(string)
}
