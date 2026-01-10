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
    Application = "kubernetes-multi-cloud"
  }

  common_labels = {
    project     = lower(local.project_name)
    environment = lower(local.environment)
    managed_by  = "terraform"
  }
}

module "eks" {
  source = "./eks"

  project_name        = local.project_name
  environment         = local.environment
  region              = var.aws_region
  vpc_cidr            = var.aws_vpc_cidr
  kubernetes_version  = var.kubernetes_version
  node_instance_types = var.aws_node_instance_types
  node_min_size       = var.node_min_size
  node_max_size       = var.node_max_size
  node_desired_size   = var.node_desired_size
  enable_spot_nodes   = var.enable_spot_nodes
  common_tags         = local.common_tags
}

module "aks" {
  source = "./aks"

  project_name       = local.project_name
  environment        = local.environment
  location           = var.azure_location
  vnet_cidr          = var.azure_vnet_cidr
  kubernetes_version = var.kubernetes_version
  node_vm_size       = var.azure_node_vm_size
  node_min_count     = var.node_min_size
  node_max_count     = var.node_max_size
  node_count         = var.node_desired_size
  enable_spot_nodes  = var.enable_spot_nodes
  common_tags        = local.common_tags
}

module "gke" {
  source = "./gke"

  project_name       = local.project_name
  environment        = local.environment
  project_id         = var.gcp_project_id
  region             = var.gcp_region
  zone               = var.gcp_zone
  subnet_cidr        = var.gcp_subnet_cidr
  pods_cidr          = var.gcp_pods_cidr
  services_cidr      = var.gcp_services_cidr
  kubernetes_version = var.kubernetes_version
  machine_type       = var.gcp_machine_type
  node_min_count     = var.node_min_size
  node_max_count     = var.node_max_size
  node_count         = var.node_desired_size
  enable_preemptible = var.enable_spot_nodes
  common_labels      = local.common_labels
}
