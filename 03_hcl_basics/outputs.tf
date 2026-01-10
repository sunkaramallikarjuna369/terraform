output "environment" {
  description = "Current environment"
  value       = var.environment
}

output "project_name" {
  description = "Project name"
  value       = var.project_name
}

output "full_name" {
  description = "Full resource name prefix"
  value       = "${var.project_name}-${var.environment}"
}

output "instance_type_selected" {
  description = "Instance type based on environment"
  value       = var.environment == "production" ? "t2.large" : var.instance_type
}

output "all_ports" {
  description = "All configured ports"
  value       = var.ports
}

output "port_count" {
  description = "Number of ports configured"
  value       = length(var.ports)
}

output "merged_tags" {
  description = "All tags merged with defaults"
  value = merge(
    {
      Environment = var.environment
      Project     = var.project_name
      ManagedBy   = "Terraform"
    },
    var.tags
  )
}

output "availability_zone_list" {
  description = "Formatted availability zones"
  value       = join(", ", var.availability_zones)
}
