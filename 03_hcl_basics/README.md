# Module 03: HCL Basics (HashiCorp Configuration Language)

```
╔══════════════════════════════════════════════════════════════════════════════════════╗
║                                                                                      ║
║   ██╗  ██╗ ██████╗██╗         ██████╗  █████╗ ███████╗██╗ ██████╗███████╗           ║
║   ██║  ██║██╔════╝██║         ██╔══██╗██╔══██╗██╔════╝██║██╔════╝██╔════╝           ║
║   ███████║██║     ██║         ██████╔╝███████║███████╗██║██║     ███████╗           ║
║   ██╔══██║██║     ██║         ██╔══██╗██╔══██║╚════██║██║██║     ╚════██║           ║
║   ██║  ██║╚██████╗███████╗    ██████╔╝██║  ██║███████║██║╚██████╗███████║           ║
║   ╚═╝  ╚═╝ ╚═════╝╚══════╝    ╚═════╝ ╚═╝  ╚═╝╚══════╝╚═╝ ╚═════╝╚══════╝           ║
║                                                                                      ║
║                    HashiCorp Configuration Language                                  ║
║                                                                                      ║
╚══════════════════════════════════════════════════════════════════════════════════════╝
```

## What is HCL?

HCL (HashiCorp Configuration Language) is the language used to write Terraform configurations. It's designed to be human-readable and machine-friendly.

```
┌─────────────────────────────────────────────────────────────────────────────────────┐
│                              HCL OVERVIEW                                            │
├─────────────────────────────────────────────────────────────────────────────────────┤
│                                                                                     │
│   HCL is like a recipe for your infrastructure:                                     │
│                                                                                     │
│   ┌─────────────────────────────────────────────────────────────────────────────┐   │
│   │                                                                             │   │
│   │   RECIPE (HCL)                          RESULT (Infrastructure)             │   │
│   │   ════════════                          ════════════════════════            │   │
│   │                                                                             │   │
│   │   resource "aws_instance" "web" {       ┌─────────────────────┐             │   │
│   │     ami           = "ami-123"     ───▶  │   🖥️ EC2 Instance   │             │   │
│   │     instance_type = "t2.micro"          │   t2.micro          │             │   │
│   │   }                                     └─────────────────────┘             │   │
│   │                                                                             │   │
│   └─────────────────────────────────────────────────────────────────────────────┘   │
│                                                                                     │
│   Key Features:                                                                     │
│   • Human-readable syntax                                                           │
│   • Declarative (describe WHAT, not HOW)                                            │
│   • Supports comments                                                               │
│   • JSON-compatible                                                                 │
│                                                                                     │
└─────────────────────────────────────────────────────────────────────────────────────┘
```

## Basic Syntax

```
┌─────────────────────────────────────────────────────────────────────────────────────┐
│                              HCL BASIC SYNTAX                                        │
├─────────────────────────────────────────────────────────────────────────────────────┤
│                                                                                     │
│   BLOCKS                                                                            │
│   ══════                                                                            │
│   Everything in HCL is organized into blocks:                                       │
│                                                                                     │
│   ┌─────────────────────────────────────────────────────────────────────────────┐   │
│   │                                                                             │   │
│   │   block_type "label1" "label2" {                                            │   │
│   │     argument1 = value1                                                      │   │
│   │     argument2 = value2                                                      │   │
│   │                                                                             │   │
│   │     nested_block {                                                          │   │
│   │       nested_argument = value                                               │   │
│   │     }                                                                       │   │
│   │   }                                                                         │   │
│   │                                                                             │   │
│   └─────────────────────────────────────────────────────────────────────────────┘   │
│                                                                                     │
│   EXAMPLE:                                                                          │
│   ┌─────────────────────────────────────────────────────────────────────────────┐   │
│   │                                                                             │   │
│   │   resource "aws_instance" "web_server" {                                    │   │
│   │   ────────  ──────────────  ──────────                                      │   │
│   │   block     type label      name label                                      │   │
│   │   type                                                                      │   │
│   │                                                                             │   │
│   │     ami           = "ami-12345678"    ◀── argument                          │   │
│   │     instance_type = "t2.micro"        ◀── argument                          │   │
│   │                                                                             │   │
│   │     tags = {                          ◀── nested block                      │   │
│   │       Name = "WebServer"                                                    │   │
│   │     }                                                                       │   │
│   │   }                                                                         │   │
│   │                                                                             │   │
│   └─────────────────────────────────────────────────────────────────────────────┘   │
│                                                                                     │
└─────────────────────────────────────────────────────────────────────────────────────┘
```

## Data Types

```
┌─────────────────────────────────────────────────────────────────────────────────────┐
│                              HCL DATA TYPES                                          │
├─────────────────────────────────────────────────────────────────────────────────────┤
│                                                                                     │
│   STRING                                                                            │
│   ══════                                                                            │
│   name = "hello world"                                                              │
│   multiline = <<EOF                                                                 │
│   This is a                                                                         │
│   multiline string                                                                  │
│   EOF                                                                               │
│                                                                                     │
│   ─────────────────────────────────────────────────────────────────────────────     │
│                                                                                     │
│   NUMBER                                                                            │
│   ══════                                                                            │
│   count = 5                                                                         │
│   price = 10.50                                                                     │
│                                                                                     │
│   ─────────────────────────────────────────────────────────────────────────────     │
│                                                                                     │
│   BOOLEAN                                                                           │
│   ═══════                                                                           │
│   enabled = true                                                                    │
│   disabled = false                                                                  │
│                                                                                     │
│   ─────────────────────────────────────────────────────────────────────────────     │
│                                                                                     │
│   LIST (Array)                                                                      │
│   ════════════                                                                      │
│   availability_zones = ["us-east-1a", "us-east-1b", "us-east-1c"]                   │
│   ports = [80, 443, 8080]                                                           │
│                                                                                     │
│   ─────────────────────────────────────────────────────────────────────────────     │
│                                                                                     │
│   MAP (Object)                                                                      │
│   ════════════                                                                      │
│   tags = {                                                                          │
│     Name        = "MyServer"                                                        │
│     Environment = "Production"                                                      │
│     Team        = "DevOps"                                                          │
│   }                                                                                 │
│                                                                                     │
│   ─────────────────────────────────────────────────────────────────────────────     │
│                                                                                     │
│   NULL                                                                              │
│   ════                                                                              │
│   optional_value = null                                                             │
│                                                                                     │
└─────────────────────────────────────────────────────────────────────────────────────┘
```

## Variables

```
┌─────────────────────────────────────────────────────────────────────────────────────┐
│                              VARIABLES IN HCL                                        │
├─────────────────────────────────────────────────────────────────────────────────────┤
│                                                                                     │
│   DECLARING VARIABLES (variables.tf)                                                │
│   ══════════════════════════════════                                                │
│                                                                                     │
│   ┌─────────────────────────────────────────────────────────────────────────────┐   │
│   │                                                                             │   │
│   │   variable "instance_type" {                                                │   │
│   │     description = "EC2 instance type"                                       │   │
│   │     type        = string                                                    │   │
│   │     default     = "t2.micro"                                                │   │
│   │   }                                                                         │   │
│   │                                                                             │   │
│   │   variable "environment" {                                                  │   │
│   │     description = "Environment name"                                        │   │
│   │     type        = string                                                    │   │
│   │     # No default = required variable                                        │   │
│   │   }                                                                         │   │
│   │                                                                             │   │
│   │   variable "ports" {                                                        │   │
│   │     description = "List of ports to open"                                   │   │
│   │     type        = list(number)                                              │   │
│   │     default     = [80, 443]                                                 │   │
│   │   }                                                                         │   │
│   │                                                                             │   │
│   │   variable "tags" {                                                         │   │
│   │     description = "Resource tags"                                           │   │
│   │     type        = map(string)                                               │   │
│   │     default     = {}                                                        │   │
│   │   }                                                                         │   │
│   │                                                                             │   │
│   └─────────────────────────────────────────────────────────────────────────────┘   │
│                                                                                     │
│   USING VARIABLES                                                                   │
│   ═══════════════                                                                   │
│                                                                                     │
│   ┌─────────────────────────────────────────────────────────────────────────────┐   │
│   │                                                                             │   │
│   │   resource "aws_instance" "web" {                                           │   │
│   │     ami           = "ami-12345678"                                          │   │
│   │     instance_type = var.instance_type    ◀── Using variable                 │   │
│   │                                                                             │   │
│   │     tags = var.tags                                                         │   │
│   │   }                                                                         │   │
│   │                                                                             │   │
│   └─────────────────────────────────────────────────────────────────────────────┘   │
│                                                                                     │
│   SETTING VARIABLE VALUES                                                           │
│   ═══════════════════════                                                           │
│                                                                                     │
│   Method 1: terraform.tfvars file                                                   │
│   ┌─────────────────────────────────────────────────────────────────────────────┐   │
│   │   instance_type = "t2.small"                                                │   │
│   │   environment   = "production"                                              │   │
│   │   ports         = [80, 443, 8080]                                           │   │
│   └─────────────────────────────────────────────────────────────────────────────┘   │
│                                                                                     │
│   Method 2: Command line                                                            │
│   ┌─────────────────────────────────────────────────────────────────────────────┐   │
│   │   terraform apply -var="instance_type=t2.small"                             │   │
│   └─────────────────────────────────────────────────────────────────────────────┘   │
│                                                                                     │
│   Method 3: Environment variables                                                   │
│   ┌─────────────────────────────────────────────────────────────────────────────┐   │
│   │   export TF_VAR_instance_type="t2.small"                                    │   │
│   └─────────────────────────────────────────────────────────────────────────────┘   │
│                                                                                     │
└─────────────────────────────────────────────────────────────────────────────────────┘
```

## Outputs

```
┌─────────────────────────────────────────────────────────────────────────────────────┐
│                              OUTPUTS IN HCL                                          │
├─────────────────────────────────────────────────────────────────────────────────────┤
│                                                                                     │
│   Outputs display values after terraform apply:                                     │
│                                                                                     │
│   ┌─────────────────────────────────────────────────────────────────────────────┐   │
│   │                                                                             │   │
│   │   output "instance_ip" {                                                    │   │
│   │     description = "Public IP of the instance"                               │   │
│   │     value       = aws_instance.web.public_ip                                │   │
│   │   }                                                                         │   │
│   │                                                                             │   │
│   │   output "instance_id" {                                                    │   │
│   │     description = "ID of the instance"                                      │   │
│   │     value       = aws_instance.web.id                                       │   │
│   │   }                                                                         │   │
│   │                                                                             │   │
│   │   output "database_endpoint" {                                              │   │
│   │     description = "Database connection endpoint"                            │   │
│   │     value       = aws_db_instance.main.endpoint                             │   │
│   │     sensitive   = true    # Hide in logs                                    │   │
│   │   }                                                                         │   │
│   │                                                                             │   │
│   └─────────────────────────────────────────────────────────────────────────────┘   │
│                                                                                     │
│   After terraform apply:                                                            │
│   ┌─────────────────────────────────────────────────────────────────────────────┐   │
│   │   Outputs:                                                                  │   │
│   │                                                                             │   │
│   │   instance_id = "i-1234567890abcdef0"                                       │   │
│   │   instance_ip = "54.123.45.67"                                              │   │
│   │   database_endpoint = <sensitive>                                           │   │
│   └─────────────────────────────────────────────────────────────────────────────┘   │
│                                                                                     │
└─────────────────────────────────────────────────────────────────────────────────────┘
```

## Expressions and Functions

```
┌─────────────────────────────────────────────────────────────────────────────────────┐
│                         EXPRESSIONS AND FUNCTIONS                                    │
├─────────────────────────────────────────────────────────────────────────────────────┤
│                                                                                     │
│   STRING INTERPOLATION                                                              │
│   ════════════════════                                                              │
│                                                                                     │
│   name = "web-${var.environment}-server"                                            │
│   # Result: "web-production-server"                                                 │
│                                                                                     │
│   ─────────────────────────────────────────────────────────────────────────────     │
│                                                                                     │
│   CONDITIONAL EXPRESSION                                                            │
│   ══════════════════════                                                            │
│                                                                                     │
│   instance_type = var.environment == "production" ? "t2.large" : "t2.micro"         │
│   # If production, use t2.large, else use t2.micro                                  │
│                                                                                     │
│   ─────────────────────────────────────────────────────────────────────────────     │
│                                                                                     │
│   COMMON FUNCTIONS                                                                  │
│   ════════════════                                                                  │
│                                                                                     │
│   # String functions                                                                │
│   upper("hello")           # "HELLO"                                                │
│   lower("HELLO")           # "hello"                                                │
│   join("-", ["a", "b"])    # "a-b"                                                  │
│   split(",", "a,b,c")      # ["a", "b", "c"]                                        │
│   format("Hello, %s!", "World")  # "Hello, World!"                                  │
│                                                                                     │
│   # Numeric functions                                                               │
│   max(5, 12, 9)            # 12                                                     │
│   min(5, 12, 9)            # 5                                                      │
│   ceil(5.1)                # 6                                                      │
│   floor(5.9)               # 5                                                      │
│                                                                                     │
│   # Collection functions                                                            │
│   length(["a", "b", "c"])  # 3                                                      │
│   element(["a", "b"], 0)   # "a"                                                    │
│   contains(["a", "b"], "a") # true                                                  │
│   merge({a=1}, {b=2})      # {a=1, b=2}                                             │
│                                                                                     │
│   # File functions                                                                  │
│   file("script.sh")        # Read file contents                                     │
│   fileexists("file.txt")   # true/false                                             │
│   templatefile("template.tpl", {name = "John"})                                     │
│                                                                                     │
└─────────────────────────────────────────────────────────────────────────────────────┘
```

## Locals

```
┌─────────────────────────────────────────────────────────────────────────────────────┐
│                              LOCAL VALUES                                            │
├─────────────────────────────────────────────────────────────────────────────────────┤
│                                                                                     │
│   Locals are like constants - computed values you can reuse:                        │
│                                                                                     │
│   ┌─────────────────────────────────────────────────────────────────────────────┐   │
│   │                                                                             │   │
│   │   locals {                                                                  │   │
│   │     common_tags = {                                                         │   │
│   │       Environment = var.environment                                         │   │
│   │       Project     = var.project_name                                        │   │
│   │       ManagedBy   = "Terraform"                                             │   │
│   │     }                                                                       │   │
│   │                                                                             │   │
│   │     name_prefix = "${var.project_name}-${var.environment}"                  │   │
│   │   }                                                                         │   │
│   │                                                                             │   │
│   │   resource "aws_instance" "web" {                                           │   │
│   │     ami           = "ami-12345678"                                          │   │
│   │     instance_type = "t2.micro"                                              │   │
│   │                                                                             │   │
│   │     tags = merge(local.common_tags, {                                       │   │
│   │       Name = "${local.name_prefix}-web"                                     │   │
│   │     })                                                                      │   │
│   │   }                                                                         │   │
│   │                                                                             │   │
│   └─────────────────────────────────────────────────────────────────────────────┘   │
│                                                                                     │
└─────────────────────────────────────────────────────────────────────────────────────┘
```

## Complete Example

See the `examples/` folder for complete working examples.

```hcl
# variables.tf
variable "environment" {
  description = "Environment name"
  type        = string
  default     = "dev"
}

variable "instance_count" {
  description = "Number of instances"
  type        = number
  default     = 1
}

# main.tf
locals {
  common_tags = {
    Environment = var.environment
    ManagedBy   = "Terraform"
  }
}

resource "aws_instance" "web" {
  count         = var.instance_count
  ami           = "ami-12345678"
  instance_type = var.environment == "production" ? "t2.large" : "t2.micro"

  tags = merge(local.common_tags, {
    Name = "web-${var.environment}-${count.index + 1}"
  })
}

# outputs.tf
output "instance_ips" {
  description = "Public IPs of all instances"
  value       = aws_instance.web[*].public_ip
}
```

## Summary

```
┌─────────────────────────────────────────────────────────────────────────────────────┐
│                              MODULE 03 SUMMARY                                       │
├─────────────────────────────────────────────────────────────────────────────────────┤
│                                                                                     │
│   What You Learned:                                                                 │
│                                                                                     │
│   ✓ HCL basic syntax (blocks, arguments, labels)                                    │
│   ✓ Data types (string, number, bool, list, map)                                    │
│   ✓ Variables (declaring, using, setting values)                                    │
│   ✓ Outputs (displaying values after apply)                                         │
│   ✓ Expressions (interpolation, conditionals)                                       │
│   ✓ Functions (string, numeric, collection)                                         │
│   ✓ Locals (reusable computed values)                                               │
│                                                                                     │
└─────────────────────────────────────────────────────────────────────────────────────┘
```

## Next Steps

```bash
cd ../04_terraform_basics
```

## Resources

- [HCL Native Syntax Specification](https://github.com/hashicorp/hcl/blob/main/hclsyntax/spec.md)
- [Terraform Configuration Language](https://developer.hashicorp.com/terraform/language)
- [Terraform Functions](https://developer.hashicorp.com/terraform/language/functions)
