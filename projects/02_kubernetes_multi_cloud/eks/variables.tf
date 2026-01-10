variable "project_name" {
  description = "Project name"
  type        = string
}

variable "environment" {
  description = "Environment name"
  type        = string
}

variable "region" {
  description = "AWS region"
  type        = string
}

variable "vpc_cidr" {
  description = "VPC CIDR"
  type        = string
}

variable "kubernetes_version" {
  description = "Kubernetes version"
  type        = string
}

variable "node_instance_types" {
  description = "Node instance types"
  type        = list(string)
}

variable "node_min_size" {
  description = "Minimum node count"
  type        = number
}

variable "node_max_size" {
  description = "Maximum node count"
  type        = number
}

variable "node_desired_size" {
  description = "Desired node count"
  type        = number
}

variable "enable_spot_nodes" {
  description = "Enable spot nodes"
  type        = bool
}

variable "common_tags" {
  description = "Common tags"
  type        = map(string)
}
