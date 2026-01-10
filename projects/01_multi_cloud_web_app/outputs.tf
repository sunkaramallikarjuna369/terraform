output "aws_vpc_id" {
  description = "AWS VPC ID"
  value       = module.aws_infrastructure.vpc_id
}

output "aws_alb_dns" {
  description = "AWS ALB DNS name"
  value       = module.aws_infrastructure.alb_dns_name
}

output "aws_rds_endpoint" {
  description = "AWS RDS endpoint"
  value       = module.aws_infrastructure.rds_endpoint
  sensitive   = true
}

output "azure_resource_group" {
  description = "Azure resource group name"
  value       = module.azure_infrastructure.resource_group_name
}

output "azure_app_gateway_ip" {
  description = "Azure Application Gateway public IP"
  value       = module.azure_infrastructure.app_gateway_public_ip
}

output "azure_sql_server" {
  description = "Azure SQL Server FQDN"
  value       = module.azure_infrastructure.sql_server_fqdn
  sensitive   = true
}

output "gcp_network_name" {
  description = "GCP VPC network name"
  value       = module.gcp_infrastructure.network_name
}

output "gcp_load_balancer_ip" {
  description = "GCP Load Balancer IP"
  value       = module.gcp_infrastructure.load_balancer_ip
}

output "gcp_sql_instance" {
  description = "GCP Cloud SQL instance connection name"
  value       = module.gcp_infrastructure.sql_connection_name
  sensitive   = true
}

output "multi_cloud_summary" {
  description = "Multi-cloud deployment summary"
  value = {
    aws = {
      region   = var.aws_primary_region
      vpc_id   = module.aws_infrastructure.vpc_id
      alb_dns  = module.aws_infrastructure.alb_dns_name
    }
    azure = {
      location        = var.azure_primary_location
      resource_group  = module.azure_infrastructure.resource_group_name
      app_gateway_ip  = module.azure_infrastructure.app_gateway_public_ip
    }
    gcp = {
      region          = var.gcp_primary_region
      network         = module.gcp_infrastructure.network_name
      load_balancer   = module.gcp_infrastructure.load_balancer_ip
    }
  }
}
