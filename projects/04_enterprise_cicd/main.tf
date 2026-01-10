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
    kubernetes = {
      source  = "hashicorp/kubernetes"
      version = ">= 2.0.0"
    }
    helm = {
      source  = "hashicorp/helm"
      version = ">= 2.0.0"
    }
  }
}

provider "aws" {
  region = var.aws_region
}

provider "azurerm" {
  features {}
}

provider "google" {
  project = var.gcp_project_id
  region  = var.gcp_region
}

locals {
  project_name = var.project_name
  environment  = var.environment

  common_tags = {
    Project     = local.project_name
    Environment = local.environment
    ManagedBy   = "Terraform"
    Application = "enterprise-cicd"
  }

  common_labels = {
    project     = lower(local.project_name)
    environment = lower(local.environment)
    managed_by  = "terraform"
  }
}

module "ci" {
  source = "./ci"

  project_name       = local.project_name
  environment        = local.environment
  aws_region         = var.aws_region
  github_repo        = var.github_repo
  github_branch      = var.github_branch
  build_timeout      = var.build_timeout
  compute_type       = var.compute_type
  common_tags        = local.common_tags
}

module "artifacts" {
  source = "./artifacts"

  project_name   = local.project_name
  environment    = local.environment
  aws_region     = var.aws_region
  azure_location = var.azure_location
  gcp_project_id = var.gcp_project_id
  gcp_region     = var.gcp_region
  common_tags    = local.common_tags
  common_labels  = local.common_labels
}

module "gitops" {
  source = "./gitops"

  project_name      = local.project_name
  environment       = local.environment
  argocd_namespace  = var.argocd_namespace
  argocd_version    = var.argocd_version
  github_repo       = var.github_repo
  environments      = var.environments
  common_tags       = local.common_tags

  depends_on = [module.ci, module.artifacts]
}
