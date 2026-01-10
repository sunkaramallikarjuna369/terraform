output "namespace" {
  description = "Application namespace"
  value       = kubernetes_namespace.apps.metadata[0].name
}

output "nginx_ingress_status" {
  description = "NGINX Ingress Controller status"
  value       = helm_release.nginx_ingress.status
}

output "cert_manager_status" {
  description = "cert-manager status"
  value       = helm_release.cert_manager.status
}

output "prometheus_status" {
  description = "Prometheus stack status"
  value       = var.enable_monitoring ? helm_release.prometheus[0].status : "disabled"
}

output "myapp_status" {
  description = "MyApp status"
  value       = helm_release.myapp.status
}
