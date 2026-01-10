# Module 01: Introduction to Infrastructure as Code

```
╔══════════════════════════════════════════════════════════════════════════════════════╗
║                                                                                      ║
║   ██╗███╗   ██╗████████╗██████╗  ██████╗ ██████╗ ██╗   ██╗ ██████╗████████╗██╗ ██████╗ ███╗   ██╗ ║
║   ██║████╗  ██║╚══██╔══╝██╔══██╗██╔═══██╗██╔══██╗██║   ██║██╔════╝╚══██╔══╝██║██╔═══██╗████╗  ██║ ║
║   ██║██╔██╗ ██║   ██║   ██████╔╝██║   ██║██║  ██║██║   ██║██║        ██║   ██║██║   ██║██╔██╗ ██║ ║
║   ██║██║╚██╗██║   ██║   ██╔══██╗██║   ██║██║  ██║██║   ██║██║        ██║   ██║██║   ██║██║╚██╗██║ ║
║   ██║██║ ╚████║   ██║   ██║  ██║╚██████╔╝██████╔╝╚██████╔╝╚██████╗   ██║   ██║╚██████╔╝██║ ╚████║ ║
║   ╚═╝╚═╝  ╚═══╝   ╚═╝   ╚═╝  ╚═╝ ╚═════╝ ╚═════╝  ╚═════╝  ╚═════╝   ╚═╝   ╚═╝ ╚═════╝ ╚═╝  ╚═══╝ ║
║                                                                                      ║
║                    Welcome to Your DevOps Journey!                                   ║
║                                                                                      ║
╚══════════════════════════════════════════════════════════════════════════════════════╝
```

## What You'll Learn

- What is Infrastructure as Code (IaC)?
- Why do we need IaC?
- What is Terraform?
- How Terraform fits in the DevOps ecosystem
- Key terminology and concepts

## Think of Infrastructure Like Building a House

```
┌─────────────────────────────────────────────────────────────────────────────────────┐
│                        BUILDING A HOUSE ANALOGY                                      │
├─────────────────────────────────────────────────────────────────────────────────────┤
│                                                                                     │
│   WITHOUT BLUEPRINTS (Manual)              WITH BLUEPRINTS (IaC)                    │
│   ═══════════════════════════              ═════════════════════                    │
│                                                                                     │
│        "Just build it!"                         ┌─────────────┐                     │
│              │                                  │  BLUEPRINT  │                     │
│              ▼                                  │  ┌───────┐  │                     │
│        ┌─────────┐                              │  │ ┌───┐ │  │                     │
│        │ 🏗️ ???  │                              │  │ │   │ │  │                     │
│        │ Maybe   │                              │  │ └───┘ │  │                     │
│        │ works?  │                              │  └───────┘  │                     │
│        └─────────┘                              └──────┬──────┘                     │
│                                                        │                            │
│   Problems:                                            ▼                            │
│   • Different every time                        ┌─────────────┐                     │
│   • Hard to replicate                           │  🏠 Perfect │                     │
│   • No documentation                            │   Every     │                     │
│   • "It worked on my machine"                   │   Time!     │                     │
│                                                 └─────────────┘                     │
│                                                                                     │
│                                                 Benefits:                           │
│                                                 • Consistent results                │
│                                                 • Easy to replicate                 │
│                                                 • Documented                        │
│                                                 • Version controlled                │
│                                                                                     │
└─────────────────────────────────────────────────────────────────────────────────────┘
```

## What is Infrastructure?

Infrastructure is everything your application needs to run:

```
┌─────────────────────────────────────────────────────────────────────────────────────┐
│                           INFRASTRUCTURE COMPONENTS                                  │
├─────────────────────────────────────────────────────────────────────────────────────┤
│                                                                                     │
│   ┌─────────────────────────────────────────────────────────────────────────────┐   │
│   │                              YOUR APPLICATION                                │   │
│   │                                   📱                                         │   │
│   └─────────────────────────────────────────────────────────────────────────────┘   │
│                                       │                                             │
│                                       │ needs                                       │
│                                       ▼                                             │
│   ┌─────────────────────────────────────────────────────────────────────────────┐   │
│   │                                                                             │   │
│   │   ┌───────────┐   ┌───────────┐   ┌───────────┐   ┌───────────┐            │   │
│   │   │  COMPUTE  │   │  STORAGE  │   │  NETWORK  │   │ DATABASE  │            │   │
│   │   │           │   │           │   │           │   │           │            │   │
│   │   │   🖥️ 🖥️    │   │   💾 💾    │   │   🌐 🔗    │   │   🗄️ 📊    │            │   │
│   │   │           │   │           │   │           │   │           │            │   │
│   │   │ • Servers │   │ • Disks   │   │ • VPCs    │   │ • MySQL   │            │   │
│   │   │ • VMs     │   │ • Buckets │   │ • Subnets │   │ • Postgres│            │   │
│   │   │ • Contain-│   │ • Volumes │   │ • Routes  │   │ • MongoDB │            │   │
│   │   │   ers     │   │           │   │ • DNS     │   │ • Redis   │            │   │
│   │   └───────────┘   └───────────┘   └───────────┘   └───────────┘            │   │
│   │                                                                             │   │
│   │   ┌───────────┐   ┌───────────┐   ┌───────────┐   ┌───────────┐            │   │
│   │   │ SECURITY  │   │   LOAD    │   │ MONITORING│   │   QUEUE   │            │   │
│   │   │           │   │ BALANCER  │   │           │   │           │            │   │
│   │   │   🔒 🛡️    │   │   ⚖️ 📊    │   │   📈 🔔    │   │   📬 📨    │            │   │
│   │   │           │   │           │   │           │   │           │            │   │
│   │   │ • Firewalls│  │ • ALB/NLB │   │ • Logs    │   │ • SQS     │            │   │
│   │   │ • IAM     │   │ • CDN     │   │ • Metrics │   │ • Kafka   │            │   │
│   │   │ • Certs   │   │ • Proxy   │   │ • Alerts  │   │ • RabbitMQ│            │   │
│   │   └───────────┘   └───────────┘   └───────────┘   └───────────┘            │   │
│   │                                                                             │   │
│   └─────────────────────────────────────────────────────────────────────────────┘   │
│                                                                                     │
│                              ALL OF THIS = INFRASTRUCTURE                           │
│                                                                                     │
└─────────────────────────────────────────────────────────────────────────────────────┘
```

## What is Infrastructure as Code (IaC)?

Infrastructure as Code means managing your infrastructure using code files instead of manual processes.

```
┌─────────────────────────────────────────────────────────────────────────────────────┐
│                         INFRASTRUCTURE AS CODE CONCEPT                               │
├─────────────────────────────────────────────────────────────────────────────────────┤
│                                                                                     │
│                                                                                     │
│   ┌─────────────────────────────────────────────────────────────────────────────┐   │
│   │                           CODE FILE (main.tf)                                │   │
│   │  ┌───────────────────────────────────────────────────────────────────────┐  │   │
│   │  │                                                                       │  │   │
│   │  │  resource "aws_instance" "web_server" {                               │  │   │
│   │  │    ami           = "ami-12345678"                                     │  │   │
│   │  │    instance_type = "t2.micro"                                         │  │   │
│   │  │                                                                       │  │   │
│   │  │    tags = {                                                           │  │   │
│   │  │      Name = "MyWebServer"                                             │  │   │
│   │  │    }                                                                  │  │   │
│   │  │  }                                                                    │  │   │
│   │  │                                                                       │  │   │
│   │  └───────────────────────────────────────────────────────────────────────┘  │   │
│   └─────────────────────────────────────────────────────────────────────────────┘   │
│                                       │                                             │
│                                       │  terraform apply                            │
│                                       ▼                                             │
│   ┌─────────────────────────────────────────────────────────────────────────────┐   │
│   │                              CLOUD PROVIDER                                  │   │
│   │                                                                             │   │
│   │                         ┌─────────────────────┐                             │   │
│   │                         │   🖥️ Web Server     │                             │   │
│   │                         │                     │                             │   │
│   │                         │   Instance: t2.micro│                             │   │
│   │                         │   Name: MyWebServer │                             │   │
│   │                         │   Status: Running   │                             │   │
│   │                         └─────────────────────┘                             │   │
│   │                                                                             │   │
│   └─────────────────────────────────────────────────────────────────────────────┘   │
│                                                                                     │
│   Your code becomes your infrastructure!                                            │
│                                                                                     │
└─────────────────────────────────────────────────────────────────────────────────────┘
```

## Why Infrastructure as Code?

```
┌─────────────────────────────────────────────────────────────────────────────────────┐
│                           BENEFITS OF IaC                                            │
├─────────────────────────────────────────────────────────────────────────────────────┤
│                                                                                     │
│   1. VERSION CONTROL                                                                │
│   ══════════════════                                                                │
│   ┌─────────────────────────────────────────────────────────────────────────────┐   │
│   │                                                                             │   │
│   │   commit 1 ──▶ commit 2 ──▶ commit 3 ──▶ commit 4                          │   │
│   │      │            │            │            │                               │   │
│   │   "Add VM"   "Add DB"    "Add LB"    "Scale up"                            │   │
│   │                                                                             │   │
│   │   You can see WHO changed WHAT and WHEN!                                    │   │
│   │   You can rollback to any previous version!                                 │   │
│   │                                                                             │   │
│   └─────────────────────────────────────────────────────────────────────────────┘   │
│                                                                                     │
│   2. CONSISTENCY                                                                    │
│   ══════════════                                                                    │
│   ┌─────────────────────────────────────────────────────────────────────────────┐   │
│   │                                                                             │   │
│   │   Same Code  ──▶  ┌─────────┐  ┌─────────┐  ┌─────────┐                    │   │
│   │                   │   DEV   │  │ STAGING │  │  PROD   │                    │   │
│   │                   │  🖥️ 🖥️   │  │  🖥️ 🖥️   │  │  🖥️ 🖥️   │                    │   │
│   │                   │ Identical│  │ Identical│  │ Identical│                   │   │
│   │                   └─────────┘  └─────────┘  └─────────┘                    │   │
│   │                                                                             │   │
│   │   All environments are EXACTLY the same!                                    │   │
│   │                                                                             │   │
│   └─────────────────────────────────────────────────────────────────────────────┘   │
│                                                                                     │
│   3. AUTOMATION                                                                     │
│   ═════════════                                                                     │
│   ┌─────────────────────────────────────────────────────────────────────────────┐   │
│   │                                                                             │   │
│   │   ┌──────────┐    ┌──────────┐    ┌──────────┐    ┌──────────┐             │   │
│   │   │   Push   │───▶│   CI/CD  │───▶│ Terraform│───▶│  Deploy  │             │   │
│   │   │   Code   │    │ Pipeline │    │  Apply   │    │  Done!   │             │   │
│   │   └──────────┘    └──────────┘    └──────────┘    └──────────┘             │   │
│   │                                                                             │   │
│   │   No manual clicking! Everything is automated!                              │   │
│   │                                                                             │   │
│   └─────────────────────────────────────────────────────────────────────────────┘   │
│                                                                                     │
│   4. DOCUMENTATION                                                                  │
│   ════════════════                                                                  │
│   ┌─────────────────────────────────────────────────────────────────────────────┐   │
│   │                                                                             │   │
│   │   Your code IS your documentation!                                          │   │
│   │                                                                             │   │
│   │   Q: "What resources do we have?"                                           │   │
│   │   A: Look at the Terraform files!                                           │   │
│   │                                                                             │   │
│   │   Q: "How is the network configured?"                                       │   │
│   │   A: Look at network.tf!                                                    │   │
│   │                                                                             │   │
│   └─────────────────────────────────────────────────────────────────────────────┘   │
│                                                                                     │
└─────────────────────────────────────────────────────────────────────────────────────┘
```

## What is Terraform?

```
┌─────────────────────────────────────────────────────────────────────────────────────┐
│                              WHAT IS TERRAFORM?                                      │
├─────────────────────────────────────────────────────────────────────────────────────┤
│                                                                                     │
│   Terraform is an open-source Infrastructure as Code tool created by HashiCorp.    │
│                                                                                     │
│   ┌─────────────────────────────────────────────────────────────────────────────┐   │
│   │                                                                             │   │
│   │                         ┌─────────────────┐                                 │   │
│   │                         │   TERRAFORM     │                                 │   │
│   │                         │                 │                                 │   │
│   │                         │   Write Code    │                                 │   │
│   │                         │       ↓         │                                 │   │
│   │                         │   Plan Changes  │                                 │   │
│   │                         │       ↓         │                                 │   │
│   │                         │   Apply Changes │                                 │   │
│   │                         │                 │                                 │   │
│   │                         └────────┬────────┘                                 │   │
│   │                                  │                                          │   │
│   │              ┌───────────────────┼───────────────────┐                      │   │
│   │              │                   │                   │                      │   │
│   │              ▼                   ▼                   ▼                      │   │
│   │        ┌─────────┐         ┌─────────┐         ┌─────────┐                  │   │
│   │        │   AWS   │         │  Azure  │         │   GCP   │                  │   │
│   │        │  ☁️ ☁️   │         │  ☁️ ☁️   │         │  ☁️ ☁️   │                  │   │
│   │        └─────────┘         └─────────┘         └─────────┘                  │   │
│   │                                                                             │   │
│   │   ONE TOOL to manage ALL cloud providers!                                   │   │
│   │                                                                             │   │
│   └─────────────────────────────────────────────────────────────────────────────┘   │
│                                                                                     │
│   Key Features:                                                                     │
│   • Declarative syntax (you describe WHAT you want, not HOW to do it)              │
│   • Provider-agnostic (works with AWS, Azure, GCP, and 1000+ more)                 │
│   • State management (tracks what exists in your infrastructure)                    │
│   • Plan before apply (see changes before making them)                              │
│                                                                                     │
└─────────────────────────────────────────────────────────────────────────────────────┘
```

## Terraform Workflow

```
┌─────────────────────────────────────────────────────────────────────────────────────┐
│                           TERRAFORM WORKFLOW                                         │
├─────────────────────────────────────────────────────────────────────────────────────┤
│                                                                                     │
│                                                                                     │
│   ┌─────────┐      ┌─────────┐      ┌─────────┐      ┌─────────┐                   │
│   │  WRITE  │ ───▶ │  INIT   │ ───▶ │  PLAN   │ ───▶ │  APPLY  │                   │
│   └─────────┘      └─────────┘      └─────────┘      └─────────┘                   │
│       │                │                │                │                          │
│       │                │                │                │                          │
│       ▼                ▼                ▼                ▼                          │
│   ┌─────────┐      ┌─────────┐      ┌─────────┐      ┌─────────┐                   │
│   │ Create  │      │Download │      │ Preview │      │ Create  │                   │
│   │ .tf     │      │providers│      │ changes │      │resources│                   │
│   │ files   │      │& modules│      │         │      │         │                   │
│   └─────────┘      └─────────┘      └─────────┘      └─────────┘                   │
│                                                                                     │
│                                                                                     │
│   STEP 1: WRITE                                                                     │
│   ═══════════════════════════════════════════════════════════════════════════════   │
│   Create your Terraform configuration files (.tf files)                             │
│                                                                                     │
│   main.tf:                                                                          │
│   ┌─────────────────────────────────────────────────────────────────────────────┐   │
│   │  provider "aws" {                                                           │   │
│   │    region = "us-east-1"                                                     │   │
│   │  }                                                                          │   │
│   │                                                                             │   │
│   │  resource "aws_instance" "example" {                                        │   │
│   │    ami           = "ami-12345678"                                           │   │
│   │    instance_type = "t2.micro"                                               │   │
│   │  }                                                                          │   │
│   └─────────────────────────────────────────────────────────────────────────────┘   │
│                                                                                     │
│                                                                                     │
│   STEP 2: INIT                                                                      │
│   ═══════════════════════════════════════════════════════════════════════════════   │
│   Initialize Terraform and download required providers                              │
│                                                                                     │
│   $ terraform init                                                                  │
│   ┌─────────────────────────────────────────────────────────────────────────────┐   │
│   │  Initializing the backend...                                                │   │
│   │  Initializing provider plugins...                                           │   │
│   │  - Finding latest version of hashicorp/aws...                               │   │
│   │  - Installing hashicorp/aws v5.0.0...                                       │   │
│   │  Terraform has been successfully initialized!                               │   │
│   └─────────────────────────────────────────────────────────────────────────────┘   │
│                                                                                     │
│                                                                                     │
│   STEP 3: PLAN                                                                      │
│   ═══════════════════════════════════════════════════════════════════════════════   │
│   Preview what Terraform will do (without making changes)                           │
│                                                                                     │
│   $ terraform plan                                                                  │
│   ┌─────────────────────────────────────────────────────────────────────────────┐   │
│   │  Terraform will perform the following actions:                              │   │
│   │                                                                             │   │
│   │    # aws_instance.example will be created                                   │   │
│   │    + resource "aws_instance" "example" {                                    │   │
│   │        + ami           = "ami-12345678"                                     │   │
│   │        + instance_type = "t2.micro"                                         │   │
│   │      }                                                                      │   │
│   │                                                                             │   │
│   │  Plan: 1 to add, 0 to change, 0 to destroy.                                 │   │
│   └─────────────────────────────────────────────────────────────────────────────┘   │
│                                                                                     │
│                                                                                     │
│   STEP 4: APPLY                                                                     │
│   ═══════════════════════════════════════════════════════════════════════════════   │
│   Apply the changes to create/modify infrastructure                                 │
│                                                                                     │
│   $ terraform apply                                                                 │
│   ┌─────────────────────────────────────────────────────────────────────────────┐   │
│   │  Do you want to perform these actions?                                      │   │
│   │    Terraform will perform the actions described above.                      │   │
│   │    Only 'yes' will be accepted to approve.                                  │   │
│   │                                                                             │   │
│   │    Enter a value: yes                                                       │   │
│   │                                                                             │   │
│   │  aws_instance.example: Creating...                                          │   │
│   │  aws_instance.example: Creation complete after 30s                          │   │
│   │                                                                             │   │
│   │  Apply complete! Resources: 1 added, 0 changed, 0 destroyed.                │   │
│   └─────────────────────────────────────────────────────────────────────────────┘   │
│                                                                                     │
└─────────────────────────────────────────────────────────────────────────────────────┘
```

## Terraform vs Other IaC Tools

```
┌─────────────────────────────────────────────────────────────────────────────────────┐
│                        IaC TOOLS COMPARISON                                          │
├─────────────────────────────────────────────────────────────────────────────────────┤
│                                                                                     │
│   Tool          │ Type        │ Cloud Support    │ Language    │ State             │
│   ══════════════│═════════════│══════════════════│═════════════│═══════════════    │
│                 │             │                  │             │                   │
│   Terraform     │ Declarative │ Multi-cloud      │ HCL         │ Yes (managed)     │
│                 │             │ (AWS,Azure,GCP+) │             │                   │
│                 │             │                  │             │                   │
│   CloudFormation│ Declarative │ AWS only         │ YAML/JSON   │ Yes (AWS managed) │
│                 │             │                  │             │                   │
│   ARM Templates │ Declarative │ Azure only       │ JSON        │ Yes (Azure)       │
│                 │             │                  │             │                   │
│   Pulumi        │ Imperative  │ Multi-cloud      │ Python/JS/  │ Yes               │
│                 │             │                  │ Go/etc      │                   │
│                 │             │                  │             │                   │
│   Ansible       │ Procedural  │ Multi-cloud      │ YAML        │ No                │
│                 │             │                  │             │                   │
│                                                                                     │
│   WHY TERRAFORM?                                                                    │
│   ┌─────────────────────────────────────────────────────────────────────────────┐   │
│   │                                                                             │   │
│   │   ✓ Works with ANY cloud provider (not locked in)                           │   │
│   │   ✓ Large community and ecosystem                                           │   │
│   │   ✓ Easy to learn HCL syntax                                                │   │
│   │   ✓ Excellent documentation                                                 │   │
│   │   ✓ Free and open source                                                    │   │
│   │   ✓ Industry standard for IaC                                               │   │
│   │                                                                             │   │
│   └─────────────────────────────────────────────────────────────────────────────┘   │
│                                                                                     │
└─────────────────────────────────────────────────────────────────────────────────────┘
```

## Key Terminology

```
┌─────────────────────────────────────────────────────────────────────────────────────┐
│                           KEY TERMINOLOGY                                            │
├─────────────────────────────────────────────────────────────────────────────────────┤
│                                                                                     │
│   PROVIDER                                                                          │
│   ════════                                                                          │
│   A plugin that lets Terraform talk to a specific cloud or service.                 │
│                                                                                     │
│   provider "aws" {           # AWS Provider                                         │
│     region = "us-east-1"                                                            │
│   }                                                                                 │
│                                                                                     │
│   ─────────────────────────────────────────────────────────────────────────────     │
│                                                                                     │
│   RESOURCE                                                                          │
│   ════════                                                                          │
│   A piece of infrastructure you want to create (VM, database, network, etc.)        │
│                                                                                     │
│   resource "aws_instance" "web" {    # Create an EC2 instance                       │
│     ami           = "ami-12345678"                                                  │
│     instance_type = "t2.micro"                                                      │
│   }                                                                                 │
│                                                                                     │
│   ─────────────────────────────────────────────────────────────────────────────     │
│                                                                                     │
│   STATE                                                                             │
│   ═════                                                                             │
│   A file that tracks what infrastructure Terraform has created.                     │
│   Terraform uses this to know what exists and what needs to change.                 │
│                                                                                     │
│   terraform.tfstate    # Contains current state of your infrastructure              │
│                                                                                     │
│   ─────────────────────────────────────────────────────────────────────────────     │
│                                                                                     │
│   MODULE                                                                            │
│   ══════                                                                            │
│   A reusable package of Terraform code. Like a function in programming.             │
│                                                                                     │
│   module "vpc" {                                                                    │
│     source = "./modules/vpc"                                                        │
│     cidr   = "10.0.0.0/16"                                                          │
│   }                                                                                 │
│                                                                                     │
│   ─────────────────────────────────────────────────────────────────────────────     │
│                                                                                     │
│   VARIABLE                                                                          │
│   ════════                                                                          │
│   Input values that make your code flexible and reusable.                           │
│                                                                                     │
│   variable "instance_type" {                                                        │
│     default = "t2.micro"                                                            │
│   }                                                                                 │
│                                                                                     │
│   ─────────────────────────────────────────────────────────────────────────────     │
│                                                                                     │
│   OUTPUT                                                                            │
│   ══════                                                                            │
│   Values that Terraform displays after running (like IP addresses).                 │
│                                                                                     │
│   output "instance_ip" {                                                            │
│     value = aws_instance.web.public_ip                                              │
│   }                                                                                 │
│                                                                                     │
└─────────────────────────────────────────────────────────────────────────────────────┘
```

## How Terraform Fits in DevOps

```
┌─────────────────────────────────────────────────────────────────────────────────────┐
│                        TERRAFORM IN THE DEVOPS LIFECYCLE                             │
├─────────────────────────────────────────────────────────────────────────────────────┤
│                                                                                     │
│                              CONTINUOUS INTEGRATION                                 │
│                              ══════════════════════                                 │
│                                                                                     │
│   ┌─────────┐    ┌─────────┐    ┌─────────┐    ┌─────────┐                         │
│   │  Code   │───▶│  Build  │───▶│  Test   │───▶│ Package │                         │
│   │         │    │         │    │         │    │         │                         │
│   └─────────┘    └─────────┘    └─────────┘    └─────────┘                         │
│                                                     │                               │
│                                                     ▼                               │
│                              CONTINUOUS DEPLOYMENT                                  │
│                              ═════════════════════                                  │
│                                                                                     │
│   ┌─────────────────────────────────────────────────────────────────────────────┐   │
│   │                                                                             │   │
│   │   ┌─────────────────┐                                                       │   │
│   │   │   TERRAFORM     │◀──── Infrastructure Code (.tf files)                  │   │
│   │   │                 │                                                       │   │
│   │   │  terraform init │                                                       │   │
│   │   │  terraform plan │                                                       │   │
│   │   │  terraform apply│                                                       │   │
│   │   └────────┬────────┘                                                       │   │
│   │            │                                                                │   │
│   │            │ Creates/Updates                                                │   │
│   │            ▼                                                                │   │
│   │   ┌─────────────────────────────────────────────────────────────────────┐   │   │
│   │   │                        INFRASTRUCTURE                                │   │   │
│   │   │                                                                     │   │   │
│   │   │   ┌─────────┐   ┌─────────┐   ┌─────────┐   ┌─────────┐            │   │   │
│   │   │   │   VPC   │   │   EC2   │   │   RDS   │   │   S3    │            │   │   │
│   │   │   └─────────┘   └─────────┘   └─────────┘   └─────────┘            │   │   │
│   │   │                                                                     │   │   │
│   │   └─────────────────────────────────────────────────────────────────────┘   │   │
│   │                                                                             │   │
│   │            │                                                                │   │
│   │            │ Deploy Application                                             │   │
│   │            ▼                                                                │   │
│   │   ┌─────────────────┐                                                       │   │
│   │   │   APPLICATION   │                                                       │   │
│   │   │   Running on    │                                                       │   │
│   │   │   Infrastructure│                                                       │   │
│   │   └─────────────────┘                                                       │   │
│   │                                                                             │   │
│   └─────────────────────────────────────────────────────────────────────────────┘   │
│                                                                                     │
└─────────────────────────────────────────────────────────────────────────────────────┘
```

## Summary

```
┌─────────────────────────────────────────────────────────────────────────────────────┐
│                              MODULE 01 SUMMARY                                       │
├─────────────────────────────────────────────────────────────────────────────────────┤
│                                                                                     │
│   What You Learned:                                                                 │
│                                                                                     │
│   ✓ Infrastructure = All the resources your application needs                       │
│   ✓ IaC = Managing infrastructure using code files                                  │
│   ✓ Terraform = Open-source IaC tool that works with any cloud                      │
│   ✓ Terraform Workflow = Write → Init → Plan → Apply                                │
│   ✓ Key concepts: Providers, Resources, State, Modules, Variables, Outputs          │
│                                                                                     │
│   ─────────────────────────────────────────────────────────────────────────────     │
│                                                                                     │
│   Key Takeaways:                                                                    │
│                                                                                     │
│   1. IaC makes infrastructure reproducible and version-controlled                   │
│   2. Terraform is cloud-agnostic (works with AWS, Azure, GCP, and more)            │
│   3. Always run "terraform plan" before "terraform apply"                           │
│   4. State files track what Terraform has created                                   │
│                                                                                     │
└─────────────────────────────────────────────────────────────────────────────────────┘
```

## Next Steps

Ready to continue? Move on to Module 02 to install Terraform and set up your environment!

```bash
cd ../02_installation
```

## Resources

- [Terraform Official Documentation](https://developer.hashicorp.com/terraform/docs)
- [What is Infrastructure as Code?](https://www.redhat.com/en/topics/automation/what-is-infrastructure-as-code-iac)
- [HashiCorp Learn - Terraform](https://developer.hashicorp.com/terraform/tutorials)
- [Terraform Registry](https://registry.terraform.io/)
