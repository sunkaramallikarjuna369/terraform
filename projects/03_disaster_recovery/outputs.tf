output "primary_vpc_id" {
  description = "Primary VPC ID"
  value       = module.primary.vpc_id
}

output "primary_rds_endpoint" {
  description = "Primary RDS endpoint"
  value       = module.primary.rds_endpoint
  sensitive   = true
}

output "primary_s3_bucket" {
  description = "Primary S3 bucket"
  value       = module.primary.s3_bucket_id
}

output "dr_resource_group" {
  description = "DR resource group"
  value       = module.dr.resource_group_name
}

output "dr_sql_server" {
  description = "DR SQL Server FQDN"
  value       = module.dr.sql_server_fqdn
  sensitive   = true
}

output "dr_storage_account" {
  description = "DR storage account"
  value       = module.dr.storage_account_name
}

output "replication_bucket" {
  description = "Replication destination bucket"
  value       = module.replication.replication_bucket_id
}

output "archive_bucket" {
  description = "GCP archive bucket"
  value       = module.replication.archive_bucket_name
}

output "dr_summary" {
  description = "Disaster recovery summary"
  value = {
    primary = {
      cloud    = "AWS"
      region   = var.aws_primary_region
      vpc_id   = module.primary.vpc_id
      database = module.primary.rds_endpoint
      storage  = module.primary.s3_bucket_id
    }
    dr = {
      cloud          = "Azure"
      location       = var.azure_dr_location
      resource_group = module.dr.resource_group_name
      database       = module.dr.sql_server_fqdn
      storage        = module.dr.storage_account_name
    }
    archive = {
      cloud   = "GCP"
      region  = var.gcp_region
      storage = module.replication.archive_bucket_name
    }
    targets = {
      rto_minutes = var.rto_minutes
      rpo_minutes = var.rpo_minutes
    }
  }
}
