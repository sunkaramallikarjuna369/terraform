# Module 04: Terraform Basics - Your First Infrastructure

```
╔══════════════════════════════════════════════════════════════════════════════════════╗
║                                                                                      ║
║   ████████╗███████╗██████╗ ██████╗  █████╗ ███████╗ ██████╗ ██████╗ ███╗   ███╗     ║
║   ╚══██╔══╝██╔════╝██╔══██╗██╔══██╗██╔══██╗██╔════╝██╔═══██╗██╔══██╗████╗ ████║     ║
║      ██║   █████╗  ██████╔╝██████╔╝███████║█████╗  ██║   ██║██████╔╝██╔████╔██║     ║
║      ██║   ██╔══╝  ██╔══██╗██╔══██╗██╔══██║██╔══╝  ██║   ██║██╔══██╗██║╚██╔╝██║     ║
║      ██║   ███████╗██║  ██║██║  ██║██║  ██║██║     ╚██████╔╝██║  ██║██║ ╚═╝ ██║     ║
║      ╚═╝   ╚══════╝╚═╝  ╚═╝╚═╝  ╚═╝╚═╝  ╚═╝╚═╝      ╚═════╝ ╚═╝  ╚═╝╚═╝     ╚═╝     ║
║                                                                                      ║
║                         Your First Infrastructure Project                            ║
║                                                                                      ║
╚══════════════════════════════════════════════════════════════════════════════════════╝
```

## What You'll Learn

- Terraform project structure
- Providers and resources
- The complete Terraform workflow
- Creating real infrastructure on AWS, Azure, and GCP

## Terraform Project Structure

```
┌─────────────────────────────────────────────────────────────────────────────────────┐
│                        TERRAFORM PROJECT STRUCTURE                                   │
├─────────────────────────────────────────────────────────────────────────────────────┤
│                                                                                     │
│   my-terraform-project/                                                             │
│   │                                                                                 │
│   ├── main.tf              # Main configuration (resources)                         │
│   │                                                                                 │
│   ├── variables.tf         # Variable declarations                                  │
│   │                                                                                 │
│   ├── outputs.tf           # Output declarations                                    │
│   │                                                                                 │
│   ├── providers.tf         # Provider configurations                                │
│   │                                                                                 │
│   ├── terraform.tfvars     # Variable values (don't commit secrets!)                │
│   │                                                                                 │
│   ├── versions.tf          # Terraform and provider version constraints             │
│   │                                                                                 │
│   └── .terraform/          # Downloaded providers (auto-generated)                  │
│       └── providers/                                                                │
│                                                                                     │
│   ─────────────────────────────────────────────────────────────────────────────     │
│                                                                                     │
│   ENTERPRISE PROJECT STRUCTURE                                                      │
│   ════════════════════════════                                                      │
│                                                                                     │
│   infrastructure/                                                                   │
│   │                                                                                 │
│   ├── environments/                                                                 │
│   │   ├── dev/                                                                      │
│   │   │   ├── main.tf                                                               │
│   │   │   ├── terraform.tfvars                                                      │
│   │   │   └── backend.tf                                                            │
│   │   ├── staging/                                                                  │
│   │   │   └── ...                                                                   │
│   │   └── production/                                                               │
│   │       └── ...                                                                   │
│   │                                                                                 │
│   ├── modules/                                                                      │
│   │   ├── vpc/                                                                      │
│   │   ├── ec2/                                                                      │
│   │   ├── rds/                                                                      │
│   │   └── s3/                                                                       │
│   │                                                                                 │
│   └── global/                                                                       │
│       ├── iam/                                                                      │
│       └── dns/                                                                      │
│                                                                                     │
└─────────────────────────────────────────────────────────────────────────────────────┘
```

## Providers

Providers are plugins that let Terraform interact with cloud platforms and services.

```
┌─────────────────────────────────────────────────────────────────────────────────────┐
│                              TERRAFORM PROVIDERS                                     │
├─────────────────────────────────────────────────────────────────────────────────────┤
│                                                                                     │
│                              ┌─────────────────┐                                    │
│                              │   TERRAFORM     │                                    │
│                              │     CORE        │                                    │
│                              └────────┬────────┘                                    │
│                                       │                                             │
│              ┌────────────────────────┼────────────────────────┐                    │
│              │                        │                        │                    │
│              ▼                        ▼                        ▼                    │
│   ┌─────────────────┐      ┌─────────────────┐      ┌─────────────────┐            │
│   │  AWS Provider   │      │ Azure Provider  │      │  GCP Provider   │            │
│   │                 │      │                 │      │                 │            │
│   │  hashicorp/aws  │      │ hashicorp/azurerm│     │ hashicorp/google│            │
│   └────────┬────────┘      └────────┬────────┘      └────────┬────────┘            │
│            │                        │                        │                      │
│            ▼                        ▼                        ▼                      │
│   ┌─────────────────┐      ┌─────────────────┐      ┌─────────────────┐            │
│   │   AWS Cloud     │      │  Azure Cloud    │      │   GCP Cloud     │            │
│   │   ☁️ ☁️ ☁️        │      │   ☁️ ☁️ ☁️        │      │   ☁️ ☁️ ☁️        │            │
│   └─────────────────┘      └─────────────────┘      └─────────────────┘            │
│                                                                                     │
└─────────────────────────────────────────────────────────────────────────────────────┘
```

### Provider Configuration Examples

```hcl
# AWS Provider
provider "aws" {
  region = "us-east-1"
}

# Azure Provider
provider "azurerm" {
  features {}
}

# GCP Provider
provider "google" {
  project = "my-project-id"
  region  = "us-central1"
}

# Multiple AWS regions
provider "aws" {
  alias  = "us_west"
  region = "us-west-2"
}

provider "aws" {
  alias  = "eu"
  region = "eu-west-1"
}
```

## Resources

Resources are the most important element in Terraform - they represent infrastructure objects.

```
┌─────────────────────────────────────────────────────────────────────────────────────┐
│                              TERRAFORM RESOURCES                                     │
├─────────────────────────────────────────────────────────────────────────────────────┤
│                                                                                     │
│   RESOURCE SYNTAX                                                                   │
│   ═══════════════                                                                   │
│                                                                                     │
│   ┌─────────────────────────────────────────────────────────────────────────────┐   │
│   │                                                                             │   │
│   │   resource "PROVIDER_TYPE" "LOCAL_NAME" {                                   │   │
│   │     argument1 = value1                                                      │   │
│   │     argument2 = value2                                                      │   │
│   │   }                                                                         │   │
│   │                                                                             │   │
│   │   ────────────────────────────────────────────────────────────────────────  │   │
│   │                                                                             │   │
│   │   resource "aws_instance" "web_server" {                                    │   │
│   │   ────────  ──────────────  ──────────                                      │   │
│   │      │           │              │                                           │   │
│   │      │           │              └── Local name (your reference)             │   │
│   │      │           │                                                          │   │
│   │      │           └── Resource type (from provider)                          │   │
│   │      │                                                                      │   │
│   │      └── Keyword                                                            │   │
│   │                                                                             │   │
│   │     ami           = "ami-12345678"                                          │   │
│   │     instance_type = "t2.micro"                                              │   │
│   │                                                                             │   │
│   │     tags = {                                                                │   │
│   │       Name = "WebServer"                                                    │   │
│   │     }                                                                       │   │
│   │   }                                                                         │   │
│   │                                                                             │   │
│   └─────────────────────────────────────────────────────────────────────────────┘   │
│                                                                                     │
│   REFERENCING RESOURCES                                                             │
│   ═════════════════════                                                             │
│                                                                                     │
│   To reference a resource attribute:                                                │
│   RESOURCE_TYPE.LOCAL_NAME.ATTRIBUTE                                                │
│                                                                                     │
│   Example: aws_instance.web_server.public_ip                                        │
│                                                                                     │
└─────────────────────────────────────────────────────────────────────────────────────┘
```

## The Terraform Workflow

```
┌─────────────────────────────────────────────────────────────────────────────────────┐
│                         TERRAFORM WORKFLOW IN DETAIL                                 │
├─────────────────────────────────────────────────────────────────────────────────────┤
│                                                                                     │
│   ┌─────────┐    ┌─────────┐    ┌─────────┐    ┌─────────┐    ┌─────────┐          │
│   │  WRITE  │───▶│  INIT   │───▶│VALIDATE │───▶│  PLAN   │───▶│  APPLY  │          │
│   └─────────┘    └─────────┘    └─────────┘    └─────────┘    └─────────┘          │
│                                                                                     │
│   ═══════════════════════════════════════════════════════════════════════════════   │
│                                                                                     │
│   1. WRITE - Create your .tf files                                                  │
│   ─────────────────────────────────                                                 │
│   Create main.tf, variables.tf, outputs.tf, etc.                                    │
│                                                                                     │
│   ═══════════════════════════════════════════════════════════════════════════════   │
│                                                                                     │
│   2. INIT - Initialize the project                                                  │
│   ────────────────────────────────                                                  │
│   $ terraform init                                                                  │
│                                                                                     │
│   ┌─────────────────────────────────────────────────────────────────────────────┐   │
│   │  Initializing the backend...                                                │   │
│   │  Initializing provider plugins...                                           │   │
│   │  - Finding hashicorp/aws versions matching ">= 5.0"...                      │   │
│   │  - Installing hashicorp/aws v5.31.0...                                      │   │
│   │  - Installed hashicorp/aws v5.31.0                                          │   │
│   │                                                                             │   │
│   │  Terraform has been successfully initialized!                               │   │
│   └─────────────────────────────────────────────────────────────────────────────┘   │
│                                                                                     │
│   What happens:                                                                     │
│   • Downloads provider plugins                                                      │
│   • Initializes backend (state storage)                                             │
│   • Creates .terraform directory                                                    │
│                                                                                     │
│   ═══════════════════════════════════════════════════════════════════════════════   │
│                                                                                     │
│   3. VALIDATE - Check syntax                                                        │
│   ──────────────────────────────                                                    │
│   $ terraform validate                                                              │
│                                                                                     │
│   ┌─────────────────────────────────────────────────────────────────────────────┐   │
│   │  Success! The configuration is valid.                                       │   │
│   └─────────────────────────────────────────────────────────────────────────────┘   │
│                                                                                     │
│   ═══════════════════════════════════════════════════════════════════════════════   │
│                                                                                     │
│   4. PLAN - Preview changes                                                         │
│   ─────────────────────────────                                                     │
│   $ terraform plan                                                                  │
│                                                                                     │
│   ┌─────────────────────────────────────────────────────────────────────────────┐   │
│   │  Terraform will perform the following actions:                              │   │
│   │                                                                             │   │
│   │    # aws_instance.web will be created                                       │   │
│   │    + resource "aws_instance" "web" {                                        │   │
│   │        + ami                          = "ami-12345678"                      │   │
│   │        + instance_type                = "t2.micro"                          │   │
│   │        + public_ip                    = (known after apply)                 │   │
│   │      }                                                                      │   │
│   │                                                                             │   │
│   │  Plan: 1 to add, 0 to change, 0 to destroy.                                 │   │
│   └─────────────────────────────────────────────────────────────────────────────┘   │
│                                                                                     │
│   Symbols:                                                                          │
│   + create    ~ update in-place    - destroy    -/+ replace                         │
│                                                                                     │
│   ═══════════════════════════════════════════════════════════════════════════════   │
│                                                                                     │
│   5. APPLY - Create infrastructure                                                  │
│   ────────────────────────────────                                                  │
│   $ terraform apply                                                                 │
│                                                                                     │
│   ┌─────────────────────────────────────────────────────────────────────────────┐   │
│   │  Do you want to perform these actions?                                      │   │
│   │    Terraform will perform the actions described above.                      │   │
│   │    Only 'yes' will be accepted to approve.                                  │   │
│   │                                                                             │   │
│   │    Enter a value: yes                                                       │   │
│   │                                                                             │   │
│   │  aws_instance.web: Creating...                                              │   │
│   │  aws_instance.web: Still creating... [10s elapsed]                          │   │
│   │  aws_instance.web: Creation complete after 32s [id=i-1234567890abcdef0]     │   │
│   │                                                                             │   │
│   │  Apply complete! Resources: 1 added, 0 changed, 0 destroyed.                │   │
│   │                                                                             │   │
│   │  Outputs:                                                                   │   │
│   │  instance_ip = "54.123.45.67"                                               │   │
│   └─────────────────────────────────────────────────────────────────────────────┘   │
│                                                                                     │
│   ═══════════════════════════════════════════════════════════════════════════════   │
│                                                                                     │
│   6. DESTROY - Remove infrastructure (when needed)                                  │
│   ────────────────────────────────────────────────                                  │
│   $ terraform destroy                                                               │
│                                                                                     │
│   ┌─────────────────────────────────────────────────────────────────────────────┐   │
│   │  Plan: 0 to add, 0 to change, 1 to destroy.                                 │   │
│   │                                                                             │   │
│   │  Do you really want to destroy all resources?                               │   │
│   │    Enter a value: yes                                                       │   │
│   │                                                                             │   │
│   │  aws_instance.web: Destroying... [id=i-1234567890abcdef0]                   │   │
│   │  aws_instance.web: Destruction complete after 30s                           │   │
│   │                                                                             │   │
│   │  Destroy complete! Resources: 1 destroyed.                                  │   │
│   └─────────────────────────────────────────────────────────────────────────────┘   │
│                                                                                     │
└─────────────────────────────────────────────────────────────────────────────────────┘
```

## Hands-On Examples

### Example 1: AWS EC2 Instance

See `aws/` folder for complete example.

### Example 2: Azure Virtual Machine

See `azure/` folder for complete example.

### Example 3: GCP Compute Instance

See `gcp/` folder for complete example.

## Data Sources

Data sources allow you to fetch information from existing resources.

```
┌─────────────────────────────────────────────────────────────────────────────────────┐
│                              DATA SOURCES                                            │
├─────────────────────────────────────────────────────────────────────────────────────┤
│                                                                                     │
│   Data sources READ information, they don't CREATE anything.                        │
│                                                                                     │
│   ┌─────────────────────────────────────────────────────────────────────────────┐   │
│   │                                                                             │   │
│   │   # Get the latest Amazon Linux 2 AMI                                       │   │
│   │   data "aws_ami" "amazon_linux" {                                           │   │
│   │     most_recent = true                                                      │   │
│   │     owners      = ["amazon"]                                                │   │
│   │                                                                             │   │
│   │     filter {                                                                │   │
│   │       name   = "name"                                                       │   │
│   │       values = ["amzn2-ami-hvm-*-x86_64-gp2"]                                │   │
│   │     }                                                                       │   │
│   │   }                                                                         │   │
│   │                                                                             │   │
│   │   # Use the data source                                                     │   │
│   │   resource "aws_instance" "web" {                                           │   │
│   │     ami           = data.aws_ami.amazon_linux.id                            │   │
│   │     instance_type = "t2.micro"                                              │   │
│   │   }                                                                         │   │
│   │                                                                             │   │
│   └─────────────────────────────────────────────────────────────────────────────┘   │
│                                                                                     │
│   Common Data Sources:                                                              │
│   • aws_ami - Find AMI IDs                                                          │
│   • aws_availability_zones - List AZs                                               │
│   • aws_vpc - Get VPC info                                                          │
│   • azurerm_subscription - Get subscription info                                    │
│   • google_compute_zones - List GCP zones                                           │
│                                                                                     │
└─────────────────────────────────────────────────────────────────────────────────────┘
```

## Resource Dependencies

```
┌─────────────────────────────────────────────────────────────────────────────────────┐
│                           RESOURCE DEPENDENCIES                                      │
├─────────────────────────────────────────────────────────────────────────────────────┤
│                                                                                     │
│   IMPLICIT DEPENDENCIES (Automatic)                                                 │
│   ══════════════════════════════════                                                │
│                                                                                     │
│   When you reference one resource in another, Terraform automatically               │
│   creates a dependency:                                                             │
│                                                                                     │
│   ┌─────────────────────────────────────────────────────────────────────────────┐   │
│   │                                                                             │   │
│   │   resource "aws_vpc" "main" {                                               │   │
│   │     cidr_block = "10.0.0.0/16"                                              │   │
│   │   }                                                                         │   │
│   │                                                                             │   │
│   │   resource "aws_subnet" "public" {                                          │   │
│   │     vpc_id     = aws_vpc.main.id    ◀── Reference creates dependency        │   │
│   │     cidr_block = "10.0.1.0/24"                                              │   │
│   │   }                                                                         │   │
│   │                                                                             │   │
│   └─────────────────────────────────────────────────────────────────────────────┘   │
│                                                                                     │
│   Terraform knows: VPC must be created BEFORE subnet                                │
│                                                                                     │
│   ─────────────────────────────────────────────────────────────────────────────     │
│                                                                                     │
│   EXPLICIT DEPENDENCIES (depends_on)                                                │
│   ═══════════════════════════════════                                               │
│                                                                                     │
│   Sometimes you need to specify dependencies manually:                              │
│                                                                                     │
│   ┌─────────────────────────────────────────────────────────────────────────────┐   │
│   │                                                                             │   │
│   │   resource "aws_s3_bucket" "logs" {                                         │   │
│   │     bucket = "my-logs-bucket"                                               │   │
│   │   }                                                                         │   │
│   │                                                                             │   │
│   │   resource "aws_instance" "web" {                                           │   │
│   │     ami           = "ami-12345678"                                          │   │
│   │     instance_type = "t2.micro"                                              │   │
│   │                                                                             │   │
│   │     depends_on = [aws_s3_bucket.logs]    ◀── Explicit dependency            │   │
│   │   }                                                                         │   │
│   │                                                                             │   │
│   └─────────────────────────────────────────────────────────────────────────────┘   │
│                                                                                     │
└─────────────────────────────────────────────────────────────────────────────────────┘
```

## Summary

```
┌─────────────────────────────────────────────────────────────────────────────────────┐
│                              MODULE 04 SUMMARY                                       │
├─────────────────────────────────────────────────────────────────────────────────────┤
│                                                                                     │
│   What You Learned:                                                                 │
│                                                                                     │
│   ✓ Terraform project structure                                                     │
│   ✓ Provider configuration (AWS, Azure, GCP)                                        │
│   ✓ Resource syntax and referencing                                                 │
│   ✓ Complete workflow (init, validate, plan, apply, destroy)                        │
│   ✓ Data sources for reading existing resources                                     │
│   ✓ Resource dependencies (implicit and explicit)                                   │
│                                                                                     │
│   ─────────────────────────────────────────────────────────────────────────────     │
│                                                                                     │
│   Key Commands:                                                                     │
│                                                                                     │
│   terraform init      - Initialize project                                          │
│   terraform validate  - Check syntax                                                │
│   terraform plan      - Preview changes                                             │
│   terraform apply     - Create/update infrastructure                                │
│   terraform destroy   - Remove infrastructure                                       │
│   terraform fmt       - Format code                                                 │
│   terraform output    - Show outputs                                                │
│                                                                                     │
└─────────────────────────────────────────────────────────────────────────────────────┘
```

## Next Steps

```bash
cd ../05_state_management
```

## Resources

- [Terraform Providers](https://registry.terraform.io/browse/providers)
- [AWS Provider Documentation](https://registry.terraform.io/providers/hashicorp/aws/latest/docs)
- [Azure Provider Documentation](https://registry.terraform.io/providers/hashicorp/azurerm/latest/docs)
- [GCP Provider Documentation](https://registry.terraform.io/providers/hashicorp/google/latest/docs)
