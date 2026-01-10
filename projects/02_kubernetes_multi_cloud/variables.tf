variable "project_name" {
  description = "Project name"
  type        = string
  default     = "k8s-multicloud"
}

variable "environment" {
  description = "Environment name"
  type        = string
  default     = "production"
}

variable "kubernetes_version" {
  description = "Kubernetes version"
  type        = string
  default     = "1.28"
}

variable "aws_region" {
  description = "AWS region"
  type        = string
  default     = "us-east-1"
}

variable "aws_vpc_cidr" {
  description = "AWS VPC CIDR"
  type        = string
  default     = "10.0.0.0/16"
}

variable "aws_node_instance_types" {
  description = "AWS node instance types"
  type        = list(string)
  default     = ["t3.large", "t3.xlarge"]
}

variable "azure_location" {
  description = "Azure location"
  type        = string
  default     = "eastus"
}

variable "azure_vnet_cidr" {
  description = "Azure VNet CIDR"
  type        = string
  default     = "10.1.0.0/16"
}

variable "azure_node_vm_size" {
  description = "Azure node VM size"
  type        = string
  default     = "Standard_D4s_v3"
}

variable "gcp_project_id" {
  description = "GCP project ID"
  type        = string
}

variable "gcp_region" {
  description = "GCP region"
  type        = string
  default     = "us-central1"
}

variable "gcp_zone" {
  description = "GCP zone"
  type        = string
  default     = "us-central1-a"
}

variable "gcp_subnet_cidr" {
  description = "GCP subnet CIDR"
  type        = string
  default     = "10.2.0.0/24"
}

variable "gcp_pods_cidr" {
  description = "GCP pods CIDR"
  type        = string
  default     = "10.3.0.0/16"
}

variable "gcp_services_cidr" {
  description = "GCP services CIDR"
  type        = string
  default     = "10.4.0.0/20"
}

variable "gcp_machine_type" {
  description = "GCP machine type"
  type        = string
  default     = "e2-standard-4"
}

variable "node_min_size" {
  description = "Minimum number of nodes"
  type        = number
  default     = 2
}

variable "node_max_size" {
  description = "Maximum number of nodes"
  type        = number
  default     = 10
}

variable "node_desired_size" {
  description = "Desired number of nodes"
  type        = number
  default     = 3
}

variable "enable_spot_nodes" {
  description = "Enable spot/preemptible nodes"
  type        = bool
  default     = true
}
