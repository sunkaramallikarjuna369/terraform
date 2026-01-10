# Module 06: Terraform Modules

```
╔══════════════════════════════════════════════════════════════════════════════════════╗
║                                                                                      ║
║   ███╗   ███╗ ██████╗ ██████╗ ██╗   ██╗██╗     ███████╗███████╗                     ║
║   ████╗ ████║██╔═══██╗██╔══██╗██║   ██║██║     ██╔════╝██╔════╝                     ║
║   ██╔████╔██║██║   ██║██║  ██║██║   ██║██║     █████╗  ███████╗                     ║
║   ██║╚██╔╝██║██║   ██║██║  ██║██║   ██║██║     ██╔══╝  ╚════██║                     ║
║   ██║ ╚═╝ ██║╚██████╔╝██████╔╝╚██████╔╝███████╗███████╗███████║                     ║
║   ╚═╝     ╚═╝ ╚═════╝ ╚═════╝  ╚═════╝ ╚══════╝╚══════╝╚══════╝                     ║
║                                                                                      ║
║                    Reusable Infrastructure Components                                ║
║                                                                                      ║
╚══════════════════════════════════════════════════════════════════════════════════════╝
```

## What are Modules?

```
┌─────────────────────────────────────────────────────────────────────────────────────┐
│                           MODULES EXPLAINED                                          │
├─────────────────────────────────────────────────────────────────────────────────────┤
│                                                                                     │
│   Think of modules like LEGO blocks - reusable pieces you can combine!              │
│                                                                                     │
│   ┌─────────────────────────────────────────────────────────────────────────────┐   │
│   │                                                                             │   │
│   │   WITHOUT MODULES                      WITH MODULES                         │   │
│   │   ═══════════════                      ════════════                         │   │
│   │                                                                             │   │
│   │   main.tf (1000 lines!)                main.tf (50 lines)                   │
│   │   ┌─────────────────────┐              ┌─────────────────────┐              │   │
│   │   │ VPC code            │              │ module "vpc" {      │              │   │
│   │   │ Subnet code         │              │   source = "./vpc"  │              │   │
│   │   │ Security group code │     ──▶      │ }                   │              │   │
│   │   │ EC2 code            │              │                     │              │   │
│   │   │ RDS code            │              │ module "ec2" {      │              │   │
│   │   │ S3 code             │              │   source = "./ec2"  │              │   │
│   │   │ ...                 │              │ }                   │              │   │
│   │   └─────────────────────┘              └─────────────────────┘              │   │
│   │                                                                             │   │
│   │   MESSY!                               CLEAN & ORGANIZED!                   │   │
│   │                                                                             │   │
│   └─────────────────────────────────────────────────────────────────────────────┘   │
│                                                                                     │
│   Benefits:                                                                         │
│   • Reusability - Use same module in multiple projects                              │
│   • Organization - Clean, maintainable code                                         │
│   • Encapsulation - Hide complexity                                                 │
│   • Consistency - Same infrastructure patterns everywhere                           │
│   • Testing - Test modules independently                                            │
│                                                                                     │
└─────────────────────────────────────────────────────────────────────────────────────┘
```

## Module Structure

```
┌─────────────────────────────────────────────────────────────────────────────────────┐
│                           MODULE STRUCTURE                                           │
├─────────────────────────────────────────────────────────────────────────────────────┤
│                                                                                     │
│   modules/                                                                          │
│   └── vpc/                          ◀── Module directory                            │
│       ├── main.tf                   ◀── Resources                                   │
│       ├── variables.tf              ◀── Input variables                             │
│       ├── outputs.tf                ◀── Output values                               │
│       ├── versions.tf               ◀── Provider requirements                       │
│       └── README.md                 ◀── Documentation                               │
│                                                                                     │
│   ─────────────────────────────────────────────────────────────────────────────     │
│                                                                                     │
│   MINIMUM REQUIRED FILES:                                                           │
│   ═══════════════════════                                                           │
│                                                                                     │
│   ┌─────────────────────────────────────────────────────────────────────────────┐   │
│   │                                                                             │   │
│   │   main.tf          - The actual resources                                   │   │
│   │   variables.tf     - Inputs the module accepts                              │   │
│   │   outputs.tf       - Values the module returns                              │   │
│   │                                                                             │   │
│   └─────────────────────────────────────────────────────────────────────────────┘   │
│                                                                                     │
│   DATA FLOW:                                                                        │
│   ══════════                                                                        │
│                                                                                     │
│   ┌─────────────┐     ┌─────────────────────────────────┐     ┌─────────────┐       │
│   │   INPUTS    │────▶│           MODULE                │────▶│  OUTPUTS    │       │
│   │ (variables) │     │  (creates resources)            │     │  (values)   │       │
│   └─────────────┘     └─────────────────────────────────┘     └─────────────┘       │
│                                                                                     │
└─────────────────────────────────────────────────────────────────────────────────────┘
```

## Creating a Module

### Step 1: Create Module Files

```
┌─────────────────────────────────────────────────────────────────────────────────────┐
│                           CREATING A VPC MODULE                                      │
├─────────────────────────────────────────────────────────────────────────────────────┤
│                                                                                     │
│   modules/vpc/variables.tf                                                          │
│   ════════════════════════                                                          │
│                                                                                     │
│   variable "vpc_cidr" {                                                             │
│     description = "CIDR block for VPC"                                              │
│     type        = string                                                            │
│     default     = "10.0.0.0/16"                                                     │
│   }                                                                                 │
│                                                                                     │
│   variable "environment" {                                                          │
│     description = "Environment name"                                                │
│     type        = string                                                            │
│   }                                                                                 │
│                                                                                     │
│   variable "public_subnet_cidrs" {                                                  │
│     description = "CIDR blocks for public subnets"                                  │
│     type        = list(string)                                                      │
│     default     = ["10.0.1.0/24", "10.0.2.0/24"]                                    │
│   }                                                                                 │
│                                                                                     │
│   ─────────────────────────────────────────────────────────────────────────────     │
│                                                                                     │
│   modules/vpc/main.tf                                                               │
│   ═══════════════════                                                               │
│                                                                                     │
│   resource "aws_vpc" "main" {                                                       │
│     cidr_block           = var.vpc_cidr                                             │
│     enable_dns_hostnames = true                                                     │
│     enable_dns_support   = true                                                     │
│                                                                                     │
│     tags = {                                                                        │
│       Name        = "${var.environment}-vpc"                                        │
│       Environment = var.environment                                                 │
│     }                                                                               │
│   }                                                                                 │
│                                                                                     │
│   resource "aws_subnet" "public" {                                                  │
│     count             = length(var.public_subnet_cidrs)                             │
│     vpc_id            = aws_vpc.main.id                                             │
│     cidr_block        = var.public_subnet_cidrs[count.index]                        │
│     availability_zone = data.aws_availability_zones.available.names[count.index]   │
│                                                                                     │
│     tags = {                                                                        │
│       Name = "${var.environment}-public-${count.index + 1}"                         │
│     }                                                                               │
│   }                                                                                 │
│                                                                                     │
│   ─────────────────────────────────────────────────────────────────────────────     │
│                                                                                     │
│   modules/vpc/outputs.tf                                                            │
│   ══════════════════════                                                            │
│                                                                                     │
│   output "vpc_id" {                                                                 │
│     description = "ID of the VPC"                                                   │
│     value       = aws_vpc.main.id                                                   │
│   }                                                                                 │
│                                                                                     │
│   output "public_subnet_ids" {                                                      │
│     description = "IDs of public subnets"                                           │
│     value       = aws_subnet.public[*].id                                           │
│   }                                                                                 │
│                                                                                     │
└─────────────────────────────────────────────────────────────────────────────────────┘
```

### Step 2: Use the Module

```hcl
module "vpc" {
  source = "./modules/vpc"

  vpc_cidr            = "10.0.0.0/16"
  environment         = "production"
  public_subnet_cidrs = ["10.0.1.0/24", "10.0.2.0/24", "10.0.3.0/24"]
}

resource "aws_instance" "web" {
  ami           = "ami-12345678"
  instance_type = "t2.micro"
  subnet_id     = module.vpc.public_subnet_ids[0]
}
```

## Module Sources

```
┌─────────────────────────────────────────────────────────────────────────────────────┐
│                           MODULE SOURCES                                             │
├─────────────────────────────────────────────────────────────────────────────────────┤
│                                                                                     │
│   LOCAL PATH                                                                        │
│   ══════════                                                                        │
│   module "vpc" {                                                                    │
│     source = "./modules/vpc"                                                        │
│   }                                                                                 │
│                                                                                     │
│   ─────────────────────────────────────────────────────────────────────────────     │
│                                                                                     │
│   TERRAFORM REGISTRY (Public)                                                       │
│   ═══════════════════════════                                                       │
│   module "vpc" {                                                                    │
│     source  = "terraform-aws-modules/vpc/aws"                                       │
│     version = "5.0.0"                                                               │
│   }                                                                                 │
│                                                                                     │
│   ─────────────────────────────────────────────────────────────────────────────     │
│                                                                                     │
│   GITHUB                                                                            │
│   ══════                                                                            │
│   module "vpc" {                                                                    │
│     source = "github.com/myorg/terraform-modules//vpc?ref=v1.0.0"                   │
│   }                                                                                 │
│                                                                                     │
│   ─────────────────────────────────────────────────────────────────────────────     │
│                                                                                     │
│   S3 BUCKET                                                                         │
│   ═════════                                                                         │
│   module "vpc" {                                                                    │
│     source = "s3::https://s3-eu-west-1.amazonaws.com/bucket/vpc.zip"                │
│   }                                                                                 │
│                                                                                     │
│   ─────────────────────────────────────────────────────────────────────────────     │
│                                                                                     │
│   GIT (Generic)                                                                     │
│   ═════════════                                                                     │
│   module "vpc" {                                                                    │
│     source = "git::https://example.com/modules.git//vpc?ref=v1.0.0"                 │
│   }                                                                                 │
│                                                                                     │
└─────────────────────────────────────────────────────────────────────────────────────┘
```

## Popular Public Modules

```
┌─────────────────────────────────────────────────────────────────────────────────────┐
│                        POPULAR TERRAFORM REGISTRY MODULES                            │
├─────────────────────────────────────────────────────────────────────────────────────┤
│                                                                                     │
│   AWS                                                                               │
│   ═══                                                                               │
│   terraform-aws-modules/vpc/aws           - VPC with subnets, NAT, etc.             │
│   terraform-aws-modules/ec2-instance/aws  - EC2 instances                           │
│   terraform-aws-modules/rds/aws           - RDS databases                           │
│   terraform-aws-modules/eks/aws           - EKS Kubernetes clusters                 │
│   terraform-aws-modules/s3-bucket/aws     - S3 buckets                              │
│                                                                                     │
│   AZURE                                                                             │
│   ═════                                                                             │
│   Azure/vnet/azurerm                      - Virtual networks                        │
│   Azure/aks/azurerm                       - AKS Kubernetes clusters                 │
│   Azure/compute/azurerm                   - Virtual machines                        │
│                                                                                     │
│   GCP                                                                               │
│   ═══                                                                               │
│   terraform-google-modules/network/google - VPC networks                            │
│   terraform-google-modules/gke/google     - GKE Kubernetes clusters                 │
│   terraform-google-modules/sql-db/google  - Cloud SQL databases                     │
│                                                                                     │
│   Browse all: https://registry.terraform.io/browse/modules                          │
│                                                                                     │
└─────────────────────────────────────────────────────────────────────────────────────┘
```

## Module Best Practices

```
┌─────────────────────────────────────────────────────────────────────────────────────┐
│                           MODULE BEST PRACTICES                                      │
├─────────────────────────────────────────────────────────────────────────────────────┤
│                                                                                     │
│   1. SINGLE RESPONSIBILITY                                                          │
│      ─────────────────────                                                          │
│      Each module should do ONE thing well                                           │
│      ✓ vpc module - creates VPC, subnets, route tables                              │
│      ✗ infrastructure module - creates everything                                   │
│                                                                                     │
│   2. USE SEMANTIC VERSIONING                                                        │
│      ─────────────────────────                                                      │
│      version = "1.2.3"                                                              │
│      • Major (1.x.x) - Breaking changes                                             │
│      • Minor (x.2.x) - New features                                                 │
│      • Patch (x.x.3) - Bug fixes                                                    │
│                                                                                     │
│   3. DOCUMENT EVERYTHING                                                            │
│      ─────────────────────                                                          │
│      • README.md with usage examples                                                │
│      • Description for every variable                                               │
│      • Description for every output                                                 │
│                                                                                     │
│   4. USE SENSIBLE DEFAULTS                                                          │
│      ─────────────────────────                                                      │
│      • Provide defaults where possible                                              │
│      • Make required variables obvious                                              │
│                                                                                     │
│   5. VALIDATE INPUTS                                                                │
│      ─────────────────                                                              │
│      variable "environment" {                                                       │
│        validation {                                                                 │
│          condition     = contains(["dev", "prod"], var.environment)                 │
│          error_message = "Must be dev or prod."                                     │
│        }                                                                            │
│      }                                                                              │
│                                                                                     │
│   6. OUTPUT USEFUL VALUES                                                           │
│      ──────────────────────                                                         │
│      • IDs of created resources                                                     │
│      • ARNs for IAM policies                                                        │
│      • Endpoints for connections                                                    │
│                                                                                     │
└─────────────────────────────────────────────────────────────────────────────────────┘
```

## Hands-On Examples

See the `modules/` folder for complete reusable module examples:
- `modules/vpc/` - VPC with public/private subnets
- `modules/ec2/` - EC2 instance with security group
- `modules/rds/` - RDS database instance

## Summary

```
┌─────────────────────────────────────────────────────────────────────────────────────┐
│                              MODULE 06 SUMMARY                                       │
├─────────────────────────────────────────────────────────────────────────────────────┤
│                                                                                     │
│   What You Learned:                                                                 │
│                                                                                     │
│   ✓ What modules are and why to use them                                            │
│   ✓ Module structure (main.tf, variables.tf, outputs.tf)                            │
│   ✓ Creating custom modules                                                         │
│   ✓ Using modules from different sources                                            │
│   ✓ Public modules from Terraform Registry                                          │
│   ✓ Module best practices                                                           │
│                                                                                     │
└─────────────────────────────────────────────────────────────────────────────────────┘
```

## Next Steps

```bash
cd ../07_kubernetes_basics
```

## Resources

- [Terraform Modules](https://developer.hashicorp.com/terraform/language/modules)
- [Terraform Registry](https://registry.terraform.io/)
- [Module Development](https://developer.hashicorp.com/terraform/language/modules/develop)
