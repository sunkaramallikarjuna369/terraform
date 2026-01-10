# Module 10: Multi-Cloud Infrastructure

```
╔══════════════════════════════════════════════════════════════════════════════════════╗
║                                                                                      ║
║   ███╗   ███╗██╗   ██╗██╗  ████████╗██╗       ██████╗██╗      ██████╗ ██╗   ██╗██████╗║
║   ████╗ ████║██║   ██║██║  ╚══██╔══╝██║      ██╔════╝██║     ██╔═══██╗██║   ██║██╔══██╗
║   ██╔████╔██║██║   ██║██║     ██║   ██║█████╗██║     ██║     ██║   ██║██║   ██║██║  ██║
║   ██║╚██╔╝██║██║   ██║██║     ██║   ██║╚════╝██║     ██║     ██║   ██║██║   ██║██║  ██║
║   ██║ ╚═╝ ██║╚██████╔╝███████╗██║   ██║      ╚██████╗███████╗╚██████╔╝╚██████╔╝██████╔╝
║   ╚═╝     ╚═╝ ╚═════╝ ╚══════╝╚═╝   ╚═╝       ╚═════╝╚══════╝ ╚═════╝  ╚═════╝ ╚═════╝║
║                                                                                      ║
║                    AWS + Azure + GCP in One Terraform Project                        ║
║                                                                                      ║
╚══════════════════════════════════════════════════════════════════════════════════════╝
```

## What is Multi-Cloud?

```
┌─────────────────────────────────────────────────────────────────────────────────────┐
│                           MULTI-CLOUD EXPLAINED                                      │
├─────────────────────────────────────────────────────────────────────────────────────┤
│                                                                                     │
│   Multi-cloud = Using multiple cloud providers in your infrastructure               │
│                                                                                     │
│   ┌─────────────────────────────────────────────────────────────────────────────┐   │
│   │                                                                             │   │
│   │                         YOUR APPLICATION                                    │   │
│   │                              │                                              │   │
│   │              ┌───────────────┼───────────────┐                              │   │
│   │              │               │               │                              │   │
│   │              ▼               ▼               ▼                              │   │
│   │   ┌─────────────────┐ ┌─────────────────┐ ┌─────────────────┐              │   │
│   │   │      AWS        │ │     AZURE       │ │      GCP        │              │   │
│   │   │                 │ │                 │ │                 │              │   │
│   │   │  • Compute      │ │  • AI/ML        │ │  • BigQuery     │              │   │
│   │   │  • S3 Storage   │ │  • Active Dir   │ │  • Kubernetes   │              │   │
│   │   │  • Lambda       │ │  • SQL Server   │ │  • Cloud Run    │              │   │
│   │   │                 │ │                 │ │                 │              │   │
│   │   └─────────────────┘ └─────────────────┘ └─────────────────┘              │   │
│   │                                                                             │   │
│   └─────────────────────────────────────────────────────────────────────────────┘   │
│                                                                                     │
│   Why Multi-Cloud?                                                                  │
│   • Avoid vendor lock-in                                                            │
│   • Best-of-breed services                                                          │
│   • Disaster recovery                                                               │
│   • Compliance requirements                                                         │
│   • Cost optimization                                                               │
│   • Geographic coverage                                                             │
│                                                                                     │
└─────────────────────────────────────────────────────────────────────────────────────┘
```

## Multi-Cloud Architecture Patterns

```
┌─────────────────────────────────────────────────────────────────────────────────────┐
│                     MULTI-CLOUD ARCHITECTURE PATTERNS                                │
├─────────────────────────────────────────────────────────────────────────────────────┤
│                                                                                     │
│   PATTERN 1: ACTIVE-ACTIVE                                                          │
│   ════════════════════════                                                          │
│                                                                                     │
│   ┌─────────────────────────────────────────────────────────────────────────────┐   │
│   │                                                                             │   │
│   │   Users ──▶ Global Load Balancer ──┬──▶ AWS (us-east-1)                    │   │
│   │                                    │                                        │   │
│   │                                    ├──▶ Azure (eastus)                      │   │
│   │                                    │                                        │   │
│   │                                    └──▶ GCP (us-central1)                   │   │
│   │                                                                             │   │
│   │   All clouds serve traffic simultaneously                                   │   │
│   │                                                                             │   │
│   └─────────────────────────────────────────────────────────────────────────────┘   │
│                                                                                     │
│   ─────────────────────────────────────────────────────────────────────────────     │
│                                                                                     │
│   PATTERN 2: ACTIVE-PASSIVE (DR)                                                    │
│   ══════════════════════════════                                                    │
│                                                                                     │
│   ┌─────────────────────────────────────────────────────────────────────────────┐   │
│   │                                                                             │   │
│   │   Users ──▶ DNS Failover ──▶ AWS (Primary)                                 │   │
│   │                    │                                                        │   │
│   │                    └──▶ Azure (Standby) ◀── Data Replication               │   │
│   │                                                                             │   │
│   │   Failover to secondary cloud if primary fails                              │   │
│   │                                                                             │   │
│   └─────────────────────────────────────────────────────────────────────────────┘   │
│                                                                                     │
│   ─────────────────────────────────────────────────────────────────────────────     │
│                                                                                     │
│   PATTERN 3: WORKLOAD DISTRIBUTION                                                  │
│   ════════════════════════════════                                                  │
│                                                                                     │
│   ┌─────────────────────────────────────────────────────────────────────────────┐   │
│   │                                                                             │   │
│   │   ┌─────────────────┐   ┌─────────────────┐   ┌─────────────────┐          │   │
│   │   │      AWS        │   │     AZURE       │   │      GCP        │          │   │
│   │   │                 │   │                 │   │                 │          │   │
│   │   │  Web Frontend   │   │  ML/AI Models   │   │  Data Analytics │          │   │
│   │   │  API Gateway    │   │  Active Dir     │   │  BigQuery       │          │   │
│   │   │  Lambda         │   │  Cognitive Svc  │   │  Dataflow       │          │   │
│   │   │                 │   │                 │   │                 │          │   │
│   │   └─────────────────┘   └─────────────────┘   └─────────────────┘          │   │
│   │                                                                             │   │
│   │   Different workloads on different clouds based on strengths               │   │
│   │                                                                             │   │
│   └─────────────────────────────────────────────────────────────────────────────┘   │
│                                                                                     │
└─────────────────────────────────────────────────────────────────────────────────────┘
```

## Multi-Provider Terraform Configuration

```
┌─────────────────────────────────────────────────────────────────────────────────────┐
│                     MULTI-PROVIDER CONFIGURATION                                     │
├─────────────────────────────────────────────────────────────────────────────────────┤
│                                                                                     │
│   terraform {                                                                       │
│     required_version = ">= 1.0.0"                                                   │
│                                                                                     │
│     required_providers {                                                            │
│       aws = {                                                                       │
│         source  = "hashicorp/aws"                                                   │
│         version = ">= 5.0.0"                                                        │
│       }                                                                             │
│       azurerm = {                                                                   │
│         source  = "hashicorp/azurerm"                                               │
│         version = ">= 3.0.0"                                                        │
│       }                                                                             │
│       google = {                                                                    │
│         source  = "hashicorp/google"                                                │
│         version = ">= 5.0.0"                                                        │
│       }                                                                             │
│     }                                                                               │
│   }                                                                                 │
│                                                                                     │
│   # AWS Provider                                                                    │
│   provider "aws" {                                                                  │
│     region = "us-east-1"                                                            │
│   }                                                                                 │
│                                                                                     │
│   # Azure Provider                                                                  │
│   provider "azurerm" {                                                              │
│     features {}                                                                     │
│   }                                                                                 │
│                                                                                     │
│   # GCP Provider                                                                    │
│   provider "google" {                                                               │
│     project = "my-project"                                                          │
│     region  = "us-central1"                                                         │
│   }                                                                                 │
│                                                                                     │
└─────────────────────────────────────────────────────────────────────────────────────┘
```

## Cloud Service Comparison

```
┌─────────────────────────────────────────────────────────────────────────────────────┐
│                        CLOUD SERVICE COMPARISON                                      │
├─────────────────────────────────────────────────────────────────────────────────────┤
│                                                                                     │
│   SERVICE          │ AWS              │ AZURE            │ GCP                      │
│   ═════════════════╪══════════════════╪══════════════════╪══════════════════════    │
│   Compute          │ EC2              │ Virtual Machines │ Compute Engine           │
│   Serverless       │ Lambda           │ Functions        │ Cloud Functions          │
│   Containers       │ ECS/EKS          │ AKS              │ GKE                      │
│   Object Storage   │ S3               │ Blob Storage     │ Cloud Storage            │
│   Block Storage    │ EBS              │ Managed Disks    │ Persistent Disk          │
│   Database (SQL)   │ RDS              │ Azure SQL        │ Cloud SQL                │
│   Database (NoSQL) │ DynamoDB         │ Cosmos DB        │ Firestore/Bigtable       │
│   VPC/Network      │ VPC              │ VNet             │ VPC                      │
│   Load Balancer    │ ALB/NLB          │ Load Balancer    │ Cloud Load Balancing     │
│   DNS              │ Route 53         │ Azure DNS        │ Cloud DNS                │
│   CDN              │ CloudFront       │ Azure CDN        │ Cloud CDN                │
│   IAM              │ IAM              │ Azure AD         │ Cloud IAM                │
│   Monitoring       │ CloudWatch       │ Azure Monitor    │ Cloud Monitoring         │
│   ML/AI            │ SageMaker        │ Azure ML         │ Vertex AI                │
│                                                                                     │
└─────────────────────────────────────────────────────────────────────────────────────┘
```

## Cross-Cloud Networking

```
┌─────────────────────────────────────────────────────────────────────────────────────┐
│                        CROSS-CLOUD NETWORKING                                        │
├─────────────────────────────────────────────────────────────────────────────────────┤
│                                                                                     │
│   ┌─────────────────────────────────────────────────────────────────────────────┐   │
│   │                                                                             │   │
│   │   ┌─────────────────┐                         ┌─────────────────┐          │   │
│   │   │      AWS        │                         │     AZURE       │          │   │
│   │   │                 │                         │                 │          │   │
│   │   │  VPC            │◀═══════════════════════▶│  VNet           │          │   │
│   │   │  10.0.0.0/16    │    VPN / Direct Connect │  10.1.0.0/16    │          │   │
│   │   │                 │    / ExpressRoute       │                 │          │   │
│   │   └────────┬────────┘                         └────────┬────────┘          │   │
│   │            │                                           │                    │   │
│   │            │         ┌─────────────────┐               │                    │   │
│   │            │         │      GCP        │               │                    │   │
│   │            │         │                 │               │                    │   │
│   │            └────────▶│  VPC            │◀──────────────┘                    │   │
│   │                      │  10.2.0.0/16    │                                    │   │
│   │                      │                 │                                    │   │
│   │                      └─────────────────┘                                    │   │
│   │                                                                             │   │
│   └─────────────────────────────────────────────────────────────────────────────┘   │
│                                                                                     │
│   Connection Options:                                                               │
│   • VPN (Site-to-Site) - Encrypted over internet                                    │
│   • Direct Connect / ExpressRoute / Interconnect - Dedicated private connection     │
│   • Transit Gateway / Virtual WAN - Hub-and-spoke topology                          │
│                                                                                     │
│   IMPORTANT: Use non-overlapping CIDR ranges!                                       │
│                                                                                     │
└─────────────────────────────────────────────────────────────────────────────────────┘
```

## Multi-Cloud Best Practices

```
┌─────────────────────────────────────────────────────────────────────────────────────┐
│                     MULTI-CLOUD BEST PRACTICES                                       │
├─────────────────────────────────────────────────────────────────────────────────────┤
│                                                                                     │
│   1. USE CONSISTENT NAMING                                                          │
│      ─────────────────────                                                          │
│      {project}-{env}-{cloud}-{resource}                                             │
│      Example: myapp-prod-aws-vpc, myapp-prod-azure-vnet                             │
│                                                                                     │
│   2. CENTRALIZE STATE MANAGEMENT                                                    │
│      ───────────────────────────                                                    │
│      • Use Terraform Cloud or single backend                                        │
│      • Separate state per cloud or per environment                                  │
│                                                                                     │
│   3. USE MODULES FOR ABSTRACTION                                                    │
│      ───────────────────────────                                                    │
│      • Create cloud-agnostic interfaces                                             │
│      • Implement per-cloud modules                                                  │
│                                                                                     │
│   4. PLAN CIDR RANGES CAREFULLY                                                     │
│      ───────────────────────────                                                    │
│      • AWS: 10.0.0.0/16                                                             │
│      • Azure: 10.1.0.0/16                                                           │
│      • GCP: 10.2.0.0/16                                                             │
│                                                                                     │
│   5. IMPLEMENT CONSISTENT TAGGING                                                   │
│      ────────────────────────────                                                   │
│      • Environment, Project, Owner, CostCenter                                      │
│      • Use locals for common tags                                                   │
│                                                                                     │
│   6. CENTRALIZE SECRETS MANAGEMENT                                                  │
│      ────────────────────────────                                                   │
│      • HashiCorp Vault                                                              │
│      • Or cloud-native (AWS Secrets Manager, Azure Key Vault, GCP Secret Manager)   │
│                                                                                     │
│   7. IMPLEMENT UNIFIED MONITORING                                                   │
│      ────────────────────────────                                                   │
│      • Datadog, Grafana Cloud, or similar                                           │
│      • Aggregate logs and metrics                                                   │
│                                                                                     │
└─────────────────────────────────────────────────────────────────────────────────────┘
```

## Hands-On Examples

See the following folders for complete multi-cloud examples:
- `basic/` - Simple multi-cloud setup
- `networking/` - Cross-cloud VPN connectivity
- `kubernetes/` - Multi-cloud Kubernetes

## Summary

```
┌─────────────────────────────────────────────────────────────────────────────────────┐
│                              MODULE 10 SUMMARY                                       │
├─────────────────────────────────────────────────────────────────────────────────────┤
│                                                                                     │
│   What You Learned:                                                                 │
│                                                                                     │
│   ✓ What multi-cloud is and why to use it                                           │
│   ✓ Multi-cloud architecture patterns                                               │
│   ✓ Multi-provider Terraform configuration                                          │
│   ✓ Cloud service comparison                                                        │
│   ✓ Cross-cloud networking                                                          │
│   ✓ Multi-cloud best practices                                                      │
│                                                                                     │
└─────────────────────────────────────────────────────────────────────────────────────┘
```

## Next Steps

```bash
cd ../11_cicd_pipelines
```

## Resources

- [Terraform Multi-Cloud](https://developer.hashicorp.com/terraform/tutorials/aws/multi-cloud-kubernetes)
- [AWS Provider](https://registry.terraform.io/providers/hashicorp/aws/latest/docs)
- [Azure Provider](https://registry.terraform.io/providers/hashicorp/azurerm/latest/docs)
- [GCP Provider](https://registry.terraform.io/providers/hashicorp/google/latest/docs)
