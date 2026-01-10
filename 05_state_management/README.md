# Module 05: State Management

```
╔══════════════════════════════════════════════════════════════════════════════════════╗
║                                                                                      ║
║   ███████╗████████╗ █████╗ ████████╗███████╗                                        ║
║   ██╔════╝╚══██╔══╝██╔══██╗╚══██╔══╝██╔════╝                                        ║
║   ███████╗   ██║   ███████║   ██║   █████╗                                          ║
║   ╚════██║   ██║   ██╔══██║   ██║   ██╔══╝                                          ║
║   ███████║   ██║   ██║  ██║   ██║   ███████╗                                        ║
║   ╚══════╝   ╚═╝   ╚═╝  ╚═╝   ╚═╝   ╚══════╝                                        ║
║                                                                                      ║
║                    Managing Terraform State Like a Pro                               ║
║                                                                                      ║
╚══════════════════════════════════════════════════════════════════════════════════════╝
```

## What is Terraform State?

```
┌─────────────────────────────────────────────────────────────────────────────────────┐
│                           TERRAFORM STATE EXPLAINED                                  │
├─────────────────────────────────────────────────────────────────────────────────────┤
│                                                                                     │
│   Think of state as Terraform's memory - it remembers what it created!              │
│                                                                                     │
│   ┌─────────────────────────────────────────────────────────────────────────────┐   │
│   │                                                                             │   │
│   │   YOUR CODE (main.tf)              TERRAFORM STATE              REAL WORLD  │   │
│   │   ═══════════════════              ═══════════════              ══════════  │   │
│   │                                                                             │   │
│   │   resource "aws_instance"          {                            ┌─────────┐ │   │
│   │     "web" {                          "aws_instance.web": {      │   EC2   │ │   │
│   │       ami = "ami-123"      ◀──▶        "id": "i-abc123",   ◀──▶ │ i-abc123│ │   │
│   │       type = "t2.micro"                "ami": "ami-123",        │         │ │   │
│   │     }                                  "type": "t2.micro"       └─────────┘ │   │
│   │                                      }                                      │   │
│   │                                    }                                        │   │
│   │                                                                             │   │
│   └─────────────────────────────────────────────────────────────────────────────┘   │
│                                                                                     │
│   State tracks:                                                                     │
│   • Resource IDs (what was created)                                                 │
│   • Resource attributes (current values)                                            │
│   • Dependencies between resources                                                  │
│   • Metadata (provider versions, etc.)                                              │
│                                                                                     │
└─────────────────────────────────────────────────────────────────────────────────────┘
```

## Why State Matters

```
┌─────────────────────────────────────────────────────────────────────────────────────┐
│                              WHY STATE MATTERS                                       │
├─────────────────────────────────────────────────────────────────────────────────────┤
│                                                                                     │
│   WITHOUT STATE                           WITH STATE                                │
│   ═════════════                           ══════════                                │
│                                                                                     │
│   terraform apply                         terraform apply                           │
│        │                                       │                                    │
│        ▼                                       ▼                                    │
│   "Create new EC2"                        "Check state..."                          │
│        │                                       │                                    │
│        ▼                                       ▼                                    │
│   Creates ANOTHER                         "EC2 already exists"                      │
│   instance every time!                         │                                    │
│        │                                       ▼                                    │
│        ▼                                  "No changes needed"                       │
│   CHAOS! Multiple                              │                                    │
│   duplicate resources                          ▼                                    │
│                                           PERFECT! Idempotent                       │
│                                                                                     │
│   ─────────────────────────────────────────────────────────────────────────────     │
│                                                                                     │
│   State enables:                                                                    │
│   • Idempotency (same result every time)                                            │
│   • Change detection (what needs updating)                                          │
│   • Resource tracking (what exists)                                                 │
│   • Dependency management (order of operations)                                     │
│                                                                                     │
└─────────────────────────────────────────────────────────────────────────────────────┘
```

## Local State vs Remote State

```
┌─────────────────────────────────────────────────────────────────────────────────────┐
│                         LOCAL STATE vs REMOTE STATE                                  │
├─────────────────────────────────────────────────────────────────────────────────────┤
│                                                                                     │
│   LOCAL STATE (Default)                   REMOTE STATE (Recommended)                │
│   ═════════════════════                   ══════════════════════════                │
│                                                                                     │
│   ┌─────────────────────┐                 ┌─────────────────────┐                   │
│   │  Your Computer      │                 │  Cloud Storage      │                   │
│   │                     │                 │                     │                   │
│   │  ┌───────────────┐  │                 │  ┌───────────────┐  │                   │
│   │  │terraform.tfstate│ │                 │  │ S3 / Azure    │  │                   │
│   │  │               │  │                 │  │ Blob / GCS    │  │                   │
│   │  │ (JSON file)   │  │                 │  │               │  │                   │
│   │  └───────────────┘  │                 │  └───────────────┘  │                   │
│   │                     │                 │         ▲           │                   │
│   └─────────────────────┘                 │         │           │                   │
│                                           └─────────┼───────────┘                   │
│   Problems:                                         │                               │
│   • Not shared with team                  ┌─────────┴───────────┐                   │
│   • Can be lost                           │                     │                   │
│   • No locking                       ┌────┴────┐           ┌────┴────┐              │
│   • No versioning                    │ Dev 1   │           │ Dev 2   │              │
│                                      │ Alice   │           │ Bob     │              │
│   Good for:                          └─────────┘           └─────────┘              │
│   • Learning                                                                        │
│   • Personal projects                 Benefits:                                     │
│                                       • Shared across team                          │
│                                       • Locking prevents conflicts                  │
│                                       • Versioning for rollback                     │
│                                       • Encrypted at rest                           │
│                                                                                     │
└─────────────────────────────────────────────────────────────────────────────────────┘
```

## Remote State Backends

```
┌─────────────────────────────────────────────────────────────────────────────────────┐
│                           REMOTE STATE BACKENDS                                      │
├─────────────────────────────────────────────────────────────────────────────────────┤
│                                                                                     │
│   ┌─────────────────┐   ┌─────────────────┐   ┌─────────────────┐                   │
│   │      AWS        │   │     AZURE       │   │      GCP        │                   │
│   │                 │   │                 │   │                 │                   │
│   │   S3 Bucket     │   │  Blob Storage   │   │   GCS Bucket    │                   │
│   │       +         │   │       +         │   │                 │                   │
│   │   DynamoDB      │   │  Blob Lease     │   │  (Built-in      │                   │
│   │   (Locking)     │   │  (Locking)      │   │   Locking)      │                   │
│   │                 │   │                 │   │                 │                   │
│   └─────────────────┘   └─────────────────┘   └─────────────────┘                   │
│                                                                                     │
│   ┌─────────────────┐   ┌─────────────────┐   ┌─────────────────┐                   │
│   │  TERRAFORM      │   │    CONSUL       │   │   POSTGRES      │                   │
│   │  CLOUD          │   │                 │   │                 │                   │
│   │                 │   │  HashiCorp's    │   │   Database      │                   │
│   │  Free tier      │   │  Service        │   │   Backend       │                   │
│   │  available      │   │  Discovery      │   │                 │                   │
│   │                 │   │                 │   │                 │                   │
│   └─────────────────┘   └─────────────────┘   └─────────────────┘                   │
│                                                                                     │
└─────────────────────────────────────────────────────────────────────────────────────┘
```

## Configuring Remote State

### AWS S3 Backend

```hcl
terraform {
  backend "s3" {
    bucket         = "my-terraform-state-bucket"
    key            = "prod/terraform.tfstate"
    region         = "us-east-1"
    encrypt        = true
    dynamodb_table = "terraform-state-lock"
  }
}
```

### Azure Blob Backend

```hcl
terraform {
  backend "azurerm" {
    resource_group_name  = "terraform-state-rg"
    storage_account_name = "tfstateaccount"
    container_name       = "tfstate"
    key                  = "prod.terraform.tfstate"
  }
}
```

### GCP GCS Backend

```hcl
terraform {
  backend "gcs" {
    bucket = "my-terraform-state-bucket"
    prefix = "terraform/state"
  }
}
```

## State Locking

```
┌─────────────────────────────────────────────────────────────────────────────────────┐
│                              STATE LOCKING                                           │
├─────────────────────────────────────────────────────────────────────────────────────┤
│                                                                                     │
│   Without Locking:                                                                  │
│   ════════════════                                                                  │
│                                                                                     │
│   ┌─────────┐                              ┌─────────┐                              │
│   │ Alice   │──── terraform apply ────▶    │  STATE  │ ◀──── terraform apply ──│ Bob │
│   └─────────┘                              └─────────┘                         └─────┘
│                                                                                     │
│   CONFLICT! Both modify state at same time = CORRUPTION                             │
│                                                                                     │
│   ─────────────────────────────────────────────────────────────────────────────     │
│                                                                                     │
│   With Locking:                                                                     │
│   ═════════════                                                                     │
│                                                                                     │
│   ┌─────────┐     1. Acquire Lock          ┌─────────┐                              │
│   │ Alice   │────────────────────────────▶ │  LOCK   │                              │
│   └─────────┘                              └────┬────┘                              │
│        │                                        │                                   │
│        │         2. Modify State               ▼                                    │
│        │         ─────────────────▶      ┌─────────┐                                │
│        │                                 │  STATE  │                                │
│        │         3. Release Lock         └─────────┘                                │
│        │         ─────────────────▶           ▲                                     │
│        │                                      │                                     │
│   ┌─────────┐     4. Now Bob can lock         │                                     │
│   │  Bob    │─────────────────────────────────┘                                     │
│   └─────────┘                                                                       │
│                                                                                     │
│   SAFE! Only one person can modify at a time                                        │
│                                                                                     │
└─────────────────────────────────────────────────────────────────────────────────────┘
```

## State Commands

```
┌─────────────────────────────────────────────────────────────────────────────────────┐
│                           TERRAFORM STATE COMMANDS                                   │
├─────────────────────────────────────────────────────────────────────────────────────┤
│                                                                                     │
│   terraform state list                                                              │
│   ════════════════════                                                              │
│   List all resources in state                                                       │
│                                                                                     │
│   $ terraform state list                                                            │
│   aws_instance.web                                                                  │
│   aws_vpc.main                                                                      │
│   aws_subnet.public                                                                 │
│                                                                                     │
│   ─────────────────────────────────────────────────────────────────────────────     │
│                                                                                     │
│   terraform state show                                                              │
│   ════════════════════                                                              │
│   Show details of a specific resource                                               │
│                                                                                     │
│   $ terraform state show aws_instance.web                                           │
│   # aws_instance.web:                                                               │
│   resource "aws_instance" "web" {                                                   │
│       ami                          = "ami-12345678"                                 │
│       id                           = "i-1234567890abcdef0"                          │
│       instance_type                = "t2.micro"                                     │
│       public_ip                    = "54.123.45.67"                                 │
│   }                                                                                 │
│                                                                                     │
│   ─────────────────────────────────────────────────────────────────────────────     │
│                                                                                     │
│   terraform state mv                                                                │
│   ══════════════════                                                                │
│   Move/rename a resource in state                                                   │
│                                                                                     │
│   $ terraform state mv aws_instance.web aws_instance.web_server                     │
│                                                                                     │
│   ─────────────────────────────────────────────────────────────────────────────     │
│                                                                                     │
│   terraform state rm                                                                │
│   ══════════════════                                                                │
│   Remove a resource from state (doesn't destroy it!)                                │
│                                                                                     │
│   $ terraform state rm aws_instance.web                                             │
│                                                                                     │
│   ─────────────────────────────────────────────────────────────────────────────     │
│                                                                                     │
│   terraform state pull                                                              │
│   ════════════════════                                                              │
│   Download and display remote state                                                 │
│                                                                                     │
│   $ terraform state pull > backup.tfstate                                           │
│                                                                                     │
│   ─────────────────────────────────────────────────────────────────────────────     │
│                                                                                     │
│   terraform state push                                                              │
│   ════════════════════                                                              │
│   Upload local state to remote (DANGEROUS!)                                         │
│                                                                                     │
│   $ terraform state push backup.tfstate                                             │
│                                                                                     │
└─────────────────────────────────────────────────────────────────────────────────────┘
```

## Workspaces

```
┌─────────────────────────────────────────────────────────────────────────────────────┐
│                           TERRAFORM WORKSPACES                                       │
├─────────────────────────────────────────────────────────────────────────────────────┤
│                                                                                     │
│   Workspaces allow multiple state files for the same configuration:                 │
│                                                                                     │
│   ┌─────────────────────────────────────────────────────────────────────────────┐   │
│   │                                                                             │   │
│   │   Same Code (main.tf)                                                       │   │
│   │        │                                                                    │   │
│   │        ├──────────────────┬──────────────────┬──────────────────┐           │   │
│   │        │                  │                  │                  │           │   │
│   │        ▼                  ▼                  ▼                  ▼           │   │
│   │   ┌─────────┐        ┌─────────┐        ┌─────────┐        ┌─────────┐      │   │
│   │   │ default │        │   dev   │        │ staging │        │  prod   │      │   │
│   │   │workspace│        │workspace│        │workspace│        │workspace│      │   │
│   │   └────┬────┘        └────┬────┘        └────┬────┘        └────┬────┘      │   │
│   │        │                  │                  │                  │           │   │
│   │        ▼                  ▼                  ▼                  ▼           │   │
│   │   terraform.         terraform.         terraform.         terraform.       │   │
│   │   tfstate            tfstate.d/         tfstate.d/         tfstate.d/       │   │
│   │                      dev/               staging/           prod/            │   │
│   │                                                                             │   │
│   └─────────────────────────────────────────────────────────────────────────────┘   │
│                                                                                     │
│   Commands:                                                                         │
│   ─────────                                                                         │
│   terraform workspace list      # List all workspaces                               │
│   terraform workspace new dev   # Create new workspace                              │
│   terraform workspace select dev # Switch to workspace                              │
│   terraform workspace show      # Show current workspace                            │
│   terraform workspace delete dev # Delete workspace                                 │
│                                                                                     │
│   Using in code:                                                                    │
│   ──────────────                                                                    │
│   resource "aws_instance" "web" {                                                   │
│     tags = {                                                                        │
│       Environment = terraform.workspace                                             │
│     }                                                                               │
│   }                                                                                 │
│                                                                                     │
└─────────────────────────────────────────────────────────────────────────────────────┘
```

## State Best Practices

```
┌─────────────────────────────────────────────────────────────────────────────────────┐
│                           STATE BEST PRACTICES                                       │
├─────────────────────────────────────────────────────────────────────────────────────┤
│                                                                                     │
│   1. ALWAYS USE REMOTE STATE FOR TEAMS                                              │
│      ─────────────────────────────────                                              │
│      • S3 + DynamoDB for AWS                                                        │
│      • Azure Blob Storage for Azure                                                 │
│      • GCS for GCP                                                                  │
│      • Terraform Cloud for any provider                                             │
│                                                                                     │
│   2. ENABLE STATE LOCKING                                                           │
│      ────────────────────────                                                       │
│      • Prevents concurrent modifications                                            │
│      • DynamoDB for AWS, built-in for others                                        │
│                                                                                     │
│   3. ENABLE ENCRYPTION                                                              │
│      ─────────────────────                                                          │
│      • State contains sensitive data                                                │
│      • Enable server-side encryption                                                │
│                                                                                     │
│   4. ENABLE VERSIONING                                                              │
│      ─────────────────────                                                          │
│      • Allows rollback if state corrupted                                           │
│      • S3 versioning, GCS versioning                                                │
│                                                                                     │
│   5. NEVER COMMIT STATE TO GIT                                                      │
│      ───────────────────────────                                                    │
│      • Add to .gitignore:                                                           │
│        *.tfstate                                                                    │
│        *.tfstate.*                                                                  │
│        .terraform/                                                                  │
│                                                                                     │
│   6. USE SEPARATE STATE PER ENVIRONMENT                                             │
│      ──────────────────────────────────                                             │
│      • dev/terraform.tfstate                                                        │
│      • staging/terraform.tfstate                                                    │
│      • prod/terraform.tfstate                                                       │
│                                                                                     │
│   7. BACKUP STATE REGULARLY                                                         │
│      ─────────────────────────                                                      │
│      • terraform state pull > backup.tfstate                                        │
│      • Store backups securely                                                       │
│                                                                                     │
└─────────────────────────────────────────────────────────────────────────────────────┘
```

## Hands-On Examples

See the `aws/`, `azure/`, and `gcp/` folders for complete remote state examples.

## Summary

```
┌─────────────────────────────────────────────────────────────────────────────────────┐
│                              MODULE 05 SUMMARY                                       │
├─────────────────────────────────────────────────────────────────────────────────────┤
│                                                                                     │
│   What You Learned:                                                                 │
│                                                                                     │
│   ✓ What Terraform state is and why it matters                                      │
│   ✓ Local vs remote state                                                           │
│   ✓ Remote state backends (S3, Azure Blob, GCS)                                     │
│   ✓ State locking for team collaboration                                            │
│   ✓ State commands (list, show, mv, rm, pull, push)                                 │
│   ✓ Workspaces for multiple environments                                            │
│   ✓ State best practices                                                            │
│                                                                                     │
└─────────────────────────────────────────────────────────────────────────────────────┘
```

## Next Steps

```bash
cd ../06_modules
```

## Resources

- [Terraform State](https://developer.hashicorp.com/terraform/language/state)
- [Backend Configuration](https://developer.hashicorp.com/terraform/language/settings/backends/configuration)
- [State Locking](https://developer.hashicorp.com/terraform/language/state/locking)
- [Workspaces](https://developer.hashicorp.com/terraform/language/state/workspaces)
