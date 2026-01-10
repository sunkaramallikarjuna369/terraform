output "aws_vpc_id" {
  description = "AWS VPC ID"
  value       = aws_vpc.main.id
}

output "aws_vpc_cidr" {
  description = "AWS VPC CIDR"
  value       = aws_vpc.main.cidr_block
}

output "aws_subnet_id" {
  description = "AWS subnet ID"
  value       = aws_subnet.public.id
}

output "azure_resource_group" {
  description = "Azure resource group name"
  value       = azurerm_resource_group.main.name
}

output "azure_vnet_id" {
  description = "Azure VNet ID"
  value       = azurerm_virtual_network.main.id
}

output "azure_vnet_cidr" {
  description = "Azure VNet CIDR"
  value       = azurerm_virtual_network.main.address_space[0]
}

output "azure_subnet_id" {
  description = "Azure subnet ID"
  value       = azurerm_subnet.public.id
}

output "gcp_network_id" {
  description = "GCP network ID"
  value       = google_compute_network.main.id
}

output "gcp_subnet_id" {
  description = "GCP subnet ID"
  value       = google_compute_subnetwork.public.id
}

output "gcp_subnet_cidr" {
  description = "GCP subnet CIDR"
  value       = google_compute_subnetwork.public.ip_cidr_range
}

output "summary" {
  description = "Multi-cloud infrastructure summary"
  value = {
    aws = {
      region = var.aws_region
      vpc_id = aws_vpc.main.id
      cidr   = aws_vpc.main.cidr_block
    }
    azure = {
      location = var.azure_location
      vnet_id  = azurerm_virtual_network.main.id
      cidr     = azurerm_virtual_network.main.address_space[0]
    }
    gcp = {
      region     = var.gcp_region
      network_id = google_compute_network.main.id
      cidr       = google_compute_subnetwork.public.ip_cidr_range
    }
  }
}
