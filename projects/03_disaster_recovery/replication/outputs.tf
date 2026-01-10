output "replication_bucket_id" {
  description = "Replication bucket ID"
  value       = aws_s3_bucket.replication.id
}

output "replication_bucket_arn" {
  description = "Replication bucket ARN"
  value       = aws_s3_bucket.replication.arn
}

output "archive_bucket_name" {
  description = "GCP archive bucket name"
  value       = google_storage_bucket.archive.name
}

output "archive_bucket_url" {
  description = "GCP archive bucket URL"
  value       = google_storage_bucket.archive.url
}

output "replication_role_arn" {
  description = "Replication IAM role ARN"
  value       = aws_iam_role.replication.arn
}
