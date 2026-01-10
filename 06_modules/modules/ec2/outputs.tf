output "instance_ids" {
  description = "IDs of EC2 instances"
  value       = aws_instance.main[*].id
}

output "instance_public_ips" {
  description = "Public IPs of EC2 instances"
  value       = aws_instance.main[*].public_ip
}

output "instance_private_ips" {
  description = "Private IPs of EC2 instances"
  value       = aws_instance.main[*].private_ip
}

output "instance_public_dns" {
  description = "Public DNS names of EC2 instances"
  value       = aws_instance.main[*].public_dns
}

output "security_group_id" {
  description = "ID of the security group"
  value       = aws_security_group.main.id
}

output "ami_id" {
  description = "AMI ID used"
  value       = local.ami_id
}
