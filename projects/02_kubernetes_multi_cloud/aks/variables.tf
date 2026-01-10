variable "project_name" {
  description = "Project name"
  type        = string
}

variable "environment" {
  description = "Environment name"
  type        = string
}

variable "location" {
  description = "Azure location"
  type        = string
}

variable "vnet_cidr" {
  description = "VNet CIDR"
  type        = string
}

variable "kubernetes_version" {
  description = "Kubernetes version"
  type        = string
}

variable "node_vm_size" {
  description = "Node VM size"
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

variable "enable_spot_nodes" {
  description = "Enable spot nodes"
  type        = bool
}

variable "common_tags" {
  description = "Common tags"
  type        = map(string)
}
