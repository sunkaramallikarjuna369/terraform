# Module 12: Terraform Best Practices

```
╔══════════════════════════════════════════════════════════════════════════════════════╗
║                                                                                      ║
║   ██████╗ ███████╗███████╗████████╗                                                 ║
║   ██╔══██╗██╔════╝██╔════╝╚══██╔══╝                                                 ║
║   ██████╔╝█████╗  ███████╗   ██║                                                    ║
║   ██╔══██╗██╔══╝  ╚════██║   ██║                                                    ║
║   ██████╔╝███████╗███████║   ██║                                                    ║
║   ╚═════╝ ╚══════╝╚══════╝   ╚═╝                                                    ║
║                                                                                      ║
║   ██████╗ ██████╗  █████╗  ██████╗████████╗██╗ ██████╗███████╗███████╗              ║
║   ██╔══██╗██╔══██╗██╔══██╗██╔════╝╚══██╔══╝██║██╔════╝██╔════╝██╔════╝              ║
║   ██████╔╝██████╔╝███████║██║        ██║   ██║██║     █████╗  ███████╗              ║
║   ██╔═══╝ ██╔══██╗██╔══██║██║        ██║   ██║██║     ██╔══╝  ╚════██║              ║
║   ██║     ██║  ██║██║  ██║╚██████╗   ██║   ██║╚██████╗███████╗███████║              ║
║   ╚═╝     ╚═╝  ╚═╝╚═╝  ╚═╝ ╚═════╝   ╚═╝   ╚═╝ ╚═════╝╚══════╝╚══════╝              ║
║                                                                                      ║
║                    Production-Ready Infrastructure Patterns                          ║
║                                                                                      ║
╚══════════════════════════════════════════════════════════════════════════════════════╝
```

## Code Organization

```
┌─────────────────────────────────────────────────────────────────────────────────────┐
│                           CODE ORGANIZATION                                          │
├─────────────────────────────────────────────────────────────────────────────────────┤
│                                                                                     │
│   RECOMMENDED PROJECT STRUCTURE                                                     │
│   ═════════════════════════════                                                     │
│                                                                                     │
│   infrastructure/                                                                   │
│   │                                                                                 │
│   ├── modules/                      # Reusable modules                              │
│   │   ├── vpc/                                                                      │
│   │   │   ├── main.tf                                                               │
│   │   │   ├── variables.tf                                                          │
│   │   │   ├── outputs.tf                                                            │
│   │   │   └── README.md                                                             │
│   │   ├── ec2/                                                                      │
│   │   ├── rds/                                                                      │
│   │   └── eks/                                                                      │
│   │                                                                                 │
│   ├── environments/                 # Environment-specific configs                  │
│   │   ├── dev/                                                                      │
│   │   │   ├── main.tf                                                               │
│   │   │   ├── variables.tf                                                          │
│   │   │   ├── terraform.tfvars                                                      │
│   │   │   └── backend.tf                                                            │
│   │   ├── staging/                                                                  │
│   │   └── production/                                                               │
│   │                                                                                 │
│   ├── global/                       # Global resources (IAM, DNS)                   │
│   │   ├── iam/                                                                      │
│   │   └── dns/                                                                      │
│   │                                                                                 │
│   └── scripts/                      # Helper scripts                                │
│       ├── init.sh                                                                   │
│       └── deploy.sh                                                                 │
│                                                                                     │
└─────────────────────────────────────────────────────────────────────────────────────┘
```

## Naming Conventions

```
┌─────────────────────────────────────────────────────────────────────────────────────┐
│                           NAMING CONVENTIONS                                         │
├─────────────────────────────────────────────────────────────────────────────────────┤
│                                                                                     │
│   RESOURCE NAMING                                                                   │
│   ═══════════════                                                                   │
│                                                                                     │
│   Pattern: {project}-{environment}-{region}-{resource}                              │
│                                                                                     │
│   Examples:                                                                         │
│   • myapp-prod-useast1-vpc                                                          │
│   • myapp-dev-euwest1-rds                                                           │
│   • myapp-staging-apne1-eks                                                         │
│                                                                                     │
│   ─────────────────────────────────────────────────────────────────────────────     │
│                                                                                     │
│   TERRAFORM NAMING                                                                  │
│   ════════════════                                                                  │
│                                                                                     │
│   Resources:     snake_case (aws_instance.web_server)                               │
│   Variables:     snake_case (var.instance_type)                                     │
│   Outputs:       snake_case (output.vpc_id)                                         │
│   Modules:       snake_case (module.vpc)                                            │
│   Files:         snake_case (main.tf, variables.tf)                                 │
│                                                                                     │
│   ─────────────────────────────────────────────────────────────────────────────     │
│                                                                                     │
│   TAGGING STRATEGY                                                                  │
│   ════════════════                                                                  │
│                                                                                     │
│   locals {                                                                          │
│     common_tags = {                                                                 │
│       Project     = var.project_name                                                │
│       Environment = var.environment                                                 │
│       ManagedBy   = "Terraform"                                                     │
│       Owner       = var.owner                                                       │
│       CostCenter  = var.cost_center                                                 │
│       CreatedAt   = timestamp()                                                     │
│     }                                                                               │
│   }                                                                                 │
│                                                                                     │
└─────────────────────────────────────────────────────────────────────────────────────┘
```

## State Management

```
┌─────────────────────────────────────────────────────────────────────────────────────┐
│                           STATE MANAGEMENT                                           │
├─────────────────────────────────────────────────────────────────────────────────────┤
│                                                                                     │
│   1. ALWAYS USE REMOTE STATE                                                        │
│      ───────────────────────                                                        │
│                                                                                     │
│   terraform {                                                                       │
│     backend "s3" {                                                                  │
│       bucket         = "mycompany-terraform-state"                                  │
│       key            = "prod/us-east-1/vpc/terraform.tfstate"                       │
│       region         = "us-east-1"                                                  │
│       encrypt        = true                                                         │
│       dynamodb_table = "terraform-state-lock"                                       │
│     }                                                                               │
│   }                                                                                 │
│                                                                                     │
│   2. STATE FILE ORGANIZATION                                                        │
│      ───────────────────────                                                        │
│                                                                                     │
│   s3://mycompany-terraform-state/                                                   │
│   ├── global/                                                                       │
│   │   ├── iam/terraform.tfstate                                                     │
│   │   └── dns/terraform.tfstate                                                     │
│   ├── prod/                                                                         │
│   │   ├── us-east-1/                                                                │
│   │   │   ├── vpc/terraform.tfstate                                                 │
│   │   │   ├── eks/terraform.tfstate                                                 │
│   │   │   └── rds/terraform.tfstate                                                 │
│   │   └── eu-west-1/                                                                │
│   └── dev/                                                                          │
│                                                                                     │
│   3. STATE ISOLATION                                                                │
│      ───────────────                                                                │
│                                                                                     │
│   • Separate state per environment                                                  │
│   • Separate state per component                                                    │
│   • Use data sources to reference other states                                      │
│                                                                                     │
└─────────────────────────────────────────────────────────────────────────────────────┘
```

## Security Best Practices

```
┌─────────────────────────────────────────────────────────────────────────────────────┐
│                        SECURITY BEST PRACTICES                                       │
├─────────────────────────────────────────────────────────────────────────────────────┤
│                                                                                     │
│   1. NEVER COMMIT SECRETS                                                           │
│      ────────────────────                                                           │
│                                                                                     │
│   .gitignore:                                                                       │
│   *.tfstate                                                                         │
│   *.tfstate.*                                                                       │
│   .terraform/                                                                       │
│   *.tfvars                                                                          │
│   !terraform.tfvars.example                                                         │
│                                                                                     │
│   2. USE SENSITIVE VARIABLES                                                        │
│      ───────────────────────                                                        │
│                                                                                     │
│   variable "db_password" {                                                          │
│     description = "Database password"                                               │
│     type        = string                                                            │
│     sensitive   = true                                                              │
│   }                                                                                 │
│                                                                                     │
│   3. ENCRYPT STATE                                                                  │
│      ─────────────                                                                  │
│                                                                                     │
│   • Enable server-side encryption on S3                                             │
│   • Use KMS for encryption keys                                                     │
│   • Enable versioning for recovery                                                  │
│                                                                                     │
│   4. USE IAM ROLES                                                                  │
│      ─────────────                                                                  │
│                                                                                     │
│   • Avoid hardcoded credentials                                                     │
│   • Use assume role for cross-account                                               │
│   • Implement least privilege                                                       │
│                                                                                     │
│   5. ENABLE AUDIT LOGGING                                                           │
│      ────────────────────                                                           │
│                                                                                     │
│   • CloudTrail for AWS                                                              │
│   • Activity Log for Azure                                                          │
│   • Audit Logs for GCP                                                              │
│                                                                                     │
└─────────────────────────────────────────────────────────────────────────────────────┘
```

## Version Constraints

```
┌─────────────────────────────────────────────────────────────────────────────────────┐
│                           VERSION CONSTRAINTS                                        │
├─────────────────────────────────────────────────────────────────────────────────────┤
│                                                                                     │
│   terraform {                                                                       │
│     required_version = ">= 1.6.0, < 2.0.0"                                          │
│                                                                                     │
│     required_providers {                                                            │
│       aws = {                                                                       │
│         source  = "hashicorp/aws"                                                   │
│         version = "~> 5.0"           # >= 5.0.0, < 6.0.0                            │
│       }                                                                             │
│       azurerm = {                                                                   │
│         source  = "hashicorp/azurerm"                                               │
│         version = ">= 3.0, < 4.0"                                                   │
│       }                                                                             │
│     }                                                                               │
│   }                                                                                 │
│                                                                                     │
│   VERSION CONSTRAINT SYNTAX                                                         │
│   ═════════════════════════                                                         │
│                                                                                     │
│   = 1.0.0      Exact version                                                        │
│   != 1.0.0     Exclude version                                                      │
│   > 1.0.0      Greater than                                                         │
│   >= 1.0.0     Greater than or equal                                                │
│   < 1.0.0      Less than                                                            │
│   <= 1.0.0     Less than or equal                                                   │
│   ~> 1.0.0     Pessimistic (>= 1.0.0, < 1.1.0)                                       │
│   ~> 1.0       Pessimistic (>= 1.0, < 2.0)                                           │
│                                                                                     │
│   LOCK FILE                                                                         │
│   ═════════                                                                         │
│                                                                                     │
│   • .terraform.lock.hcl tracks exact versions                                       │
│   • Commit this file to version control                                             │
│   • Run terraform init -upgrade to update                                           │
│                                                                                     │
└─────────────────────────────────────────────────────────────────────────────────────┘
```

## Variable Validation

```
┌─────────────────────────────────────────────────────────────────────────────────────┐
│                           VARIABLE VALIDATION                                        │
├─────────────────────────────────────────────────────────────────────────────────────┤
│                                                                                     │
│   variable "environment" {                                                          │
│     description = "Environment name"                                                │
│     type        = string                                                            │
│                                                                                     │
│     validation {                                                                    │
│       condition     = contains(["dev", "staging", "production"], var.environment)   │
│       error_message = "Environment must be dev, staging, or production."            │
│     }                                                                               │
│   }                                                                                 │
│                                                                                     │
│   variable "instance_type" {                                                        │
│     description = "EC2 instance type"                                               │
│     type        = string                                                            │
│     default     = "t3.micro"                                                        │
│                                                                                     │
│     validation {                                                                    │
│       condition     = can(regex("^t[23]\\.", var.instance_type))                    │
│       error_message = "Instance type must be t2 or t3 family."                      │
│     }                                                                               │
│   }                                                                                 │
│                                                                                     │
│   variable "cidr_block" {                                                           │
│     description = "VPC CIDR block"                                                  │
│     type        = string                                                            │
│                                                                                     │
│     validation {                                                                    │
│       condition     = can(cidrhost(var.cidr_block, 0))                              │
│       error_message = "Must be a valid CIDR block."                                 │
│     }                                                                               │
│   }                                                                                 │
│                                                                                     │
└─────────────────────────────────────────────────────────────────────────────────────┘
```

## Error Handling

```
┌─────────────────────────────────────────────────────────────────────────────────────┐
│                           ERROR HANDLING                                             │
├─────────────────────────────────────────────────────────────────────────────────────┤
│                                                                                     │
│   PRECONDITIONS                                                                     │
│   ═════════════                                                                     │
│                                                                                     │
│   resource "aws_instance" "web" {                                                   │
│     ami           = var.ami_id                                                      │
│     instance_type = var.instance_type                                               │
│                                                                                     │
│     lifecycle {                                                                     │
│       precondition {                                                                │
│         condition     = var.environment != "production" || var.instance_type != "t2.micro"
│         error_message = "Production cannot use t2.micro instances."                 │
│       }                                                                             │
│     }                                                                               │
│   }                                                                                 │
│                                                                                     │
│   POSTCONDITIONS                                                                    │
│   ══════════════                                                                    │
│                                                                                     │
│   resource "aws_instance" "web" {                                                   │
│     ami           = var.ami_id                                                      │
│     instance_type = var.instance_type                                               │
│                                                                                     │
│     lifecycle {                                                                     │
│       postcondition {                                                               │
│         condition     = self.public_ip != ""                                        │
│         error_message = "Instance must have a public IP."                           │
│       }                                                                             │
│     }                                                                               │
│   }                                                                                 │
│                                                                                     │
│   CHECK BLOCKS (Terraform 1.5+)                                                     │
│   ═════════════════════════════                                                     │
│                                                                                     │
│   check "health_check" {                                                            │
│     data "http" "api" {                                                             │
│       url = "https://api.example.com/health"                                        │
│     }                                                                               │
│                                                                                     │
│     assert {                                                                        │
│       condition     = data.http.api.status_code == 200                              │
│       error_message = "API health check failed."                                    │
│     }                                                                               │
│   }                                                                                 │
│                                                                                     │
└─────────────────────────────────────────────────────────────────────────────────────┘
```

## Testing

```
┌─────────────────────────────────────────────────────────────────────────────────────┐
│                           TESTING TERRAFORM                                          │
├─────────────────────────────────────────────────────────────────────────────────────┤
│                                                                                     │
│   TERRAFORM TEST (Built-in)                                                         │
│   ═════════════════════════                                                         │
│                                                                                     │
│   # tests/vpc_test.tftest.hcl                                                       │
│   run "create_vpc" {                                                                │
│     command = plan                                                                  │
│                                                                                     │
│     variables {                                                                     │
│       vpc_cidr = "10.0.0.0/16"                                                      │
│     }                                                                               │
│                                                                                     │
│     assert {                                                                        │
│       condition     = aws_vpc.main.cidr_block == "10.0.0.0/16"                      │
│       error_message = "VPC CIDR block is incorrect."                                │
│     }                                                                               │
│   }                                                                                 │
│                                                                                     │
│   TERRATEST (Go)                                                                    │
│   ══════════════                                                                    │
│                                                                                     │
│   func TestVpc(t *testing.T) {                                                      │
│     terraformOptions := &terraform.Options{                                         │
│       TerraformDir: "../",                                                          │
│       Vars: map[string]interface{}{                                                 │
│         "vpc_cidr": "10.0.0.0/16",                                                  │
│       },                                                                            │
│     }                                                                               │
│                                                                                     │
│     defer terraform.Destroy(t, terraformOptions)                                    │
│     terraform.InitAndApply(t, terraformOptions)                                     │
│                                                                                     │
│     vpcId := terraform.Output(t, terraformOptions, "vpc_id")                        │
│     assert.NotEmpty(t, vpcId)                                                       │
│   }                                                                                 │
│                                                                                     │
└─────────────────────────────────────────────────────────────────────────────────────┘
```

## Documentation

```
┌─────────────────────────────────────────────────────────────────────────────────────┐
│                           DOCUMENTATION                                              │
├─────────────────────────────────────────────────────────────────────────────────────┤
│                                                                                     │
│   TERRAFORM-DOCS                                                                    │
│   ══════════════                                                                    │
│                                                                                     │
│   # Install                                                                         │
│   brew install terraform-docs                                                       │
│                                                                                     │
│   # Generate docs                                                                   │
│   terraform-docs markdown table . > README.md                                       │
│                                                                                     │
│   # Auto-generate in pre-commit                                                     │
│   # .pre-commit-config.yaml                                                         │
│   repos:                                                                            │
│     - repo: https://github.com/terraform-docs/terraform-docs                        │
│       rev: v0.16.0                                                                  │
│       hooks:                                                                        │
│         - id: terraform-docs-go                                                     │
│           args: ["markdown", "table", "--output-file", "README.md", "."]            │
│                                                                                     │
│   MODULE README TEMPLATE                                                            │
│   ══════════════════════                                                            │
│                                                                                     │
│   # Module Name                                                                     │
│                                                                                     │
│   ## Description                                                                    │
│   Brief description of what this module does.                                       │
│                                                                                     │
│   ## Usage                                                                          │
│   ```hcl                                                                            │
│   module "example" {                                                                │
│     source = "./modules/example"                                                    │
│     # variables                                                                     │
│   }                                                                                 │
│   ```                                                                               │
│                                                                                     │
│   ## Requirements                                                                   │
│   ## Providers                                                                      │
│   ## Inputs                                                                         │
│   ## Outputs                                                                        │
│                                                                                     │
└─────────────────────────────────────────────────────────────────────────────────────┘
```

## Summary Checklist

```
┌─────────────────────────────────────────────────────────────────────────────────────┐
│                        BEST PRACTICES CHECKLIST                                      │
├─────────────────────────────────────────────────────────────────────────────────────┤
│                                                                                     │
│   CODE ORGANIZATION                                                                 │
│   [ ] Consistent file structure                                                     │
│   [ ] Modules for reusable components                                               │
│   [ ] Environment separation                                                        │
│                                                                                     │
│   NAMING & TAGGING                                                                  │
│   [ ] Consistent naming convention                                                  │
│   [ ] Comprehensive tagging strategy                                                │
│   [ ] Use locals for common values                                                  │
│                                                                                     │
│   STATE MANAGEMENT                                                                  │
│   [ ] Remote state backend                                                          │
│   [ ] State locking enabled                                                         │
│   [ ] State encryption enabled                                                      │
│   [ ] State versioning enabled                                                      │
│                                                                                     │
│   SECURITY                                                                          │
│   [ ] No secrets in code                                                            │
│   [ ] Sensitive variables marked                                                    │
│   [ ] IAM least privilege                                                           │
│   [ ] Security scanning in CI/CD                                                    │
│                                                                                     │
│   VERSIONING                                                                        │
│   [ ] Terraform version pinned                                                      │
│   [ ] Provider versions pinned                                                      │
│   [ ] Module versions pinned                                                        │
│   [ ] Lock file committed                                                           │
│                                                                                     │
│   VALIDATION                                                                        │
│   [ ] Variable validation rules                                                     │
│   [ ] Preconditions/postconditions                                                  │
│   [ ] terraform validate in CI                                                      │
│                                                                                     │
│   CI/CD                                                                             │
│   [ ] Automated plan on PR                                                          │
│   [ ] Manual approval for apply                                                     │
│   [ ] Security scanning                                                             │
│   [ ] Drift detection                                                               │
│                                                                                     │
│   DOCUMENTATION                                                                     │
│   [ ] README for each module                                                        │
│   [ ] Variable descriptions                                                         │
│   [ ] Output descriptions                                                           │
│   [ ] Usage examples                                                                │
│                                                                                     │
└─────────────────────────────────────────────────────────────────────────────────────┘
```

## Congratulations!

```
╔══════════════════════════════════════════════════════════════════════════════════════╗
║                                                                                      ║
║   🎉 CONGRATULATIONS! You've completed the Terraform Zero to Hero tutorial! 🎉      ║
║                                                                                      ║
║   You've learned:                                                                    ║
║   • Infrastructure as Code fundamentals                                              ║
║   • Terraform installation and setup                                                 ║
║   • HCL syntax and basics                                                            ║
║   • Terraform workflow (init, plan, apply, destroy)                                  ║
║   • State management                                                                 ║
║   • Reusable modules                                                                 ║
║   • Kubernetes basics                                                                ║
║   • Terraform + Kubernetes                                                           ║
║   • Helm charts                                                                      ║
║   • Multi-cloud infrastructure                                                       ║
║   • CI/CD pipelines                                                                  ║
║   • Best practices                                                                   ║
║                                                                                      ║
║   Now go build amazing infrastructure! 🚀                                            ║
║                                                                                      ║
╚══════════════════════════════════════════════════════════════════════════════════════╝
```

## Resources

- [Terraform Documentation](https://developer.hashicorp.com/terraform/docs)
- [Terraform Best Practices](https://www.terraform-best-practices.com/)
- [Terraform Registry](https://registry.terraform.io/)
- [HashiCorp Learn](https://developer.hashicorp.com/terraform/tutorials)
