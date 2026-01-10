output "vpc_id" {
  description = "VPC ID"
  value       = aws_vpc.main.id
}

output "private_subnet_ids" {
  description = "Private subnet IDs"
  value       = aws_subnet.private[*].id
}

output "rds_endpoint" {
  description = "RDS endpoint"
  value       = aws_db_instance.primary.endpoint
}

output "rds_arn" {
  description = "RDS ARN"
  value       = aws_db_instance.primary.arn
}

output "s3_bucket_id" {
  description = "S3 bucket ID"
  value       = aws_s3_bucket.primary.id
}

output "s3_bucket_arn" {
  description = "S3 bucket ARN"
  value       = aws_s3_bucket.primary.arn
}
