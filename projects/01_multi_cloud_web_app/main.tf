terraform {
  required_version = ">= 1.6.0"

  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = ">= 5.0.0"
    }
    azurerm = {
      source  = "hashicorp/azurerm"
      version = ">= 3.0.0"
    }
    google = {
      source  = "hashicorp/google"
      version = ">= 5.0.0"
    }
  }
}

provider "aws" {
  region = var.aws_primary_region
  alias  = "primary"
}

provider "aws" {
  region = var.aws_secondary_region
  alias  = "secondary"
}

provider "azurerm" {
  features {}
  alias = "primary"
}

provider "google" {
  project = var.gcp_project_id
  region  = var.gcp_primary_region
  alias   = "primary"
}

locals {
  project_name = var.project_name
  environment  = var.environment

  common_tags = {
    Project     = local.project_name
    Environment = local.environment
    ManagedBy   = "Terraform"
    Application = "multi-cloud-web-app"
  }

  aws_cidr     = "10.0.0.0/16"
  azure_cidr   = "10.1.0.0/16"
  gcp_cidr     = "10.2.0.0/16"
}

module "aws_infrastructure" {
  source = "./aws"

  providers = {
    aws = aws.primary
  }

  project_name     = local.project_name
  environment      = local.environment
  vpc_cidr         = local.aws_cidr
  common_tags      = local.common_tags
  instance_type    = var.aws_instance_type
  min_size         = var.min_instances
  max_size         = var.max_instances
  desired_capacity = var.desired_instances
  db_instance_class = var.aws_db_instance_class
  db_name          = var.db_name
  db_username      = var.db_username
  db_password      = var.db_password
}

module "azure_infrastructure" {
  source = "./azure"

  providers = {
    azurerm = azurerm.primary
  }

  project_name   = local.project_name
  environment    = local.environment
  location       = var.azure_primary_location
  vnet_cidr      = local.azure_cidr
  common_tags    = local.common_tags
  vm_size        = var.azure_vm_size
  instance_count = var.desired_instances
  db_sku_name    = var.azure_db_sku
  db_name        = var.db_name
  db_username    = var.db_username
  db_password    = var.db_password
}

module "gcp_infrastructure" {
  source = "./gcp"

  providers = {
    google = google.primary
  }

  project_name   = local.project_name
  environment    = local.environment
  region         = var.gcp_primary_region
  zone           = var.gcp_primary_zone
  subnet_cidr    = local.gcp_cidr
  common_labels  = local.common_tags
  machine_type   = var.gcp_machine_type
  instance_count = var.desired_instances
  db_tier        = var.gcp_db_tier
  db_name        = var.db_name
  db_username    = var.db_username
  db_password    = var.db_password
}
