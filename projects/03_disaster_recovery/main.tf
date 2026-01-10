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
  region = var.aws_dr_region
  alias  = "dr"
}

provider "azurerm" {
  features {}
  alias = "dr"
}

provider "google" {
  project = var.gcp_project_id
  region  = var.gcp_region
  alias   = "archive"
}

locals {
  project_name = var.project_name
  environment  = var.environment

  common_tags = {
    Project     = local.project_name
    Environment = local.environment
    ManagedBy   = "Terraform"
    Application = "disaster-recovery"
  }
}

module "primary" {
  source = "./primary"

  providers = {
    aws = aws.primary
  }

  project_name      = local.project_name
  environment       = local.environment
  region            = var.aws_primary_region
  vpc_cidr          = var.primary_vpc_cidr
  db_instance_class = var.db_instance_class
  db_name           = var.db_name
  db_username       = var.db_username
  db_password       = var.db_password
  common_tags       = local.common_tags
}

module "dr" {
  source = "./dr"

  providers = {
    azurerm = azurerm.dr
  }

  project_name = local.project_name
  environment  = local.environment
  location     = var.azure_dr_location
  vnet_cidr    = var.dr_vnet_cidr
  db_sku       = var.azure_db_sku
  db_name      = var.db_name
  db_username  = var.db_username
  db_password  = var.db_password
  common_tags  = local.common_tags

  depends_on = [module.primary]
}

module "replication" {
  source = "./replication"

  providers = {
    aws.primary = aws.primary
    aws.dr      = aws.dr
    google      = google.archive
  }

  project_name       = local.project_name
  environment        = local.environment
  primary_bucket_arn = module.primary.s3_bucket_arn
  primary_bucket_id  = module.primary.s3_bucket_id
  dr_region          = var.aws_dr_region
  gcp_project_id     = var.gcp_project_id
  gcp_region         = var.gcp_region
  common_tags        = local.common_tags

  depends_on = [module.primary, module.dr]
}
