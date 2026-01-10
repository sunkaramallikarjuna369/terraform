variable "kubeconfig_path" {
  description = "Path to kubeconfig file"
  type        = string
  default     = "~/.kube/config"
}

variable "namespace" {
  description = "Kubernetes namespace"
  type        = string
  default     = "applications"
}

variable "environment" {
  description = "Environment name"
  type        = string
  default     = "dev"
}

variable "nginx_ingress_version" {
  description = "NGINX Ingress Controller version"
  type        = string
  default     = "4.8.0"
}

variable "cert_manager_version" {
  description = "cert-manager version"
  type        = string
  default     = "1.13.0"
}

variable "prometheus_version" {
  description = "Prometheus stack version"
  type        = string
  default     = "55.0.0"
}

variable "enable_monitoring" {
  description = "Enable Prometheus monitoring stack"
  type        = bool
  default     = true
}

variable "grafana_admin_password" {
  description = "Grafana admin password"
  type        = string
  sensitive   = true
  default     = "admin"
}

variable "app_version" {
  description = "Application version"
  type        = string
  default     = "1.0.0"
}
