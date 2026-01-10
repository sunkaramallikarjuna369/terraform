output "eks_cluster_name" {
  description = "EKS cluster name"
  value       = module.eks.cluster_name
}

output "eks_cluster_endpoint" {
  description = "EKS cluster endpoint"
  value       = module.eks.cluster_endpoint
  sensitive   = true
}

output "eks_configure_kubectl" {
  description = "Command to configure kubectl for EKS"
  value       = module.eks.configure_kubectl
}

output "aks_cluster_name" {
  description = "AKS cluster name"
  value       = module.aks.cluster_name
}

output "aks_cluster_fqdn" {
  description = "AKS cluster FQDN"
  value       = module.aks.cluster_fqdn
  sensitive   = true
}

output "aks_configure_kubectl" {
  description = "Command to configure kubectl for AKS"
  value       = module.aks.configure_kubectl
}

output "gke_cluster_name" {
  description = "GKE cluster name"
  value       = module.gke.cluster_name
}

output "gke_cluster_endpoint" {
  description = "GKE cluster endpoint"
  value       = module.gke.cluster_endpoint
  sensitive   = true
}

output "gke_configure_kubectl" {
  description = "Command to configure kubectl for GKE"
  value       = module.gke.configure_kubectl
}

output "multi_cluster_summary" {
  description = "Multi-cluster deployment summary"
  value = {
    eks = {
      name     = module.eks.cluster_name
      region   = var.aws_region
      version  = var.kubernetes_version
      kubectl  = module.eks.configure_kubectl
    }
    aks = {
      name     = module.aks.cluster_name
      location = var.azure_location
      version  = var.kubernetes_version
      kubectl  = module.aks.configure_kubectl
    }
    gke = {
      name     = module.gke.cluster_name
      region   = var.gcp_region
      version  = var.kubernetes_version
      kubectl  = module.gke.configure_kubectl
    }
  }
}
