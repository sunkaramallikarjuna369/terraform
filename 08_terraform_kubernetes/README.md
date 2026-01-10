# Module 08: Terraform + Kubernetes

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
║                              +                                                       ║
║                                                                                      ║
║   ██╗  ██╗ █████╗ ███████╗                                                          ║
║   ██║ ██╔╝██╔══██╗██╔════╝                                                          ║
║   █████╔╝ ╚█████╔╝███████╗                                                          ║
║   ██╔═██╗ ██╔══██╗╚════██║                                                          ║
║   ██║  ██╗╚█████╔╝███████║                                                          ║
║   ╚═╝  ╚═╝ ╚════╝ ╚══════╝                                                          ║
║                                                                                      ║
║                    Managing Kubernetes with Terraform                                ║
║                                                                                      ║
╚══════════════════════════════════════════════════════════════════════════════════════╝
```

## Why Terraform + Kubernetes?

```
┌─────────────────────────────────────────────────────────────────────────────────────┐
│                        WHY TERRAFORM + KUBERNETES?                                   │
├─────────────────────────────────────────────────────────────────────────────────────┤
│                                                                                     │
│   ┌─────────────────────────────────────────────────────────────────────────────┐   │
│   │                                                                             │   │
│   │   TERRAFORM                              KUBERNETES                         │   │
│   │   ═════════                              ══════════                         │   │
│   │                                                                             │   │
│   │   Creates the CLUSTER                    Runs APPLICATIONS                  │   │
│   │   (Infrastructure)                       (Workloads)                        │   │
│   │                                                                             │   │
│   │   ┌─────────────────────┐               ┌─────────────────────┐            │   │
│   │   │  • VPC/Network      │               │  • Deployments      │            │   │
│   │   │  • EKS/AKS/GKE      │      ──▶      │  • Services         │            │   │
│   │   │  • Node Groups      │               │  • ConfigMaps       │            │   │
│   │   │  • IAM Roles        │               │  • Secrets          │            │   │
│   │   └─────────────────────┘               └─────────────────────┘            │   │
│   │                                                                             │   │
│   └─────────────────────────────────────────────────────────────────────────────┘   │
│                                                                                     │
│   Benefits of using Terraform for K8s:                                              │
│   • Single tool for infrastructure AND Kubernetes resources                         │
│   • State management for K8s objects                                                │
│   • Drift detection                                                                 │
│   • Plan before apply                                                               │
│   • Version control for everything                                                  │
│                                                                                     │
└─────────────────────────────────────────────────────────────────────────────────────┘
```

## Kubernetes Provider

```
┌─────────────────────────────────────────────────────────────────────────────────────┐
│                        KUBERNETES PROVIDER                                           │
├─────────────────────────────────────────────────────────────────────────────────────┤
│                                                                                     │
│   terraform {                                                                       │
│     required_providers {                                                            │
│       kubernetes = {                                                                │
│         source  = "hashicorp/kubernetes"                                            │
│         version = ">= 2.0.0"                                                        │
│       }                                                                             │
│     }                                                                               │
│   }                                                                                 │
│                                                                                     │
│   # Option 1: Using kubeconfig file                                                 │
│   provider "kubernetes" {                                                           │
│     config_path = "~/.kube/config"                                                  │
│   }                                                                                 │
│                                                                                     │
│   # Option 2: Using EKS cluster data                                                │
│   provider "kubernetes" {                                                           │
│     host                   = data.aws_eks_cluster.cluster.endpoint                  │
│     cluster_ca_certificate = base64decode(                                          │
│       data.aws_eks_cluster.cluster.certificate_authority[0].data                    │
│     )                                                                               │
│     token = data.aws_eks_cluster_auth.cluster.token                                 │
│   }                                                                                 │
│                                                                                     │
│   # Option 3: Using AKS cluster data                                                │
│   provider "kubernetes" {                                                           │
│     host                   = azurerm_kubernetes_cluster.main.kube_config[0].host    │
│     client_certificate     = base64decode(                                          │
│       azurerm_kubernetes_cluster.main.kube_config[0].client_certificate             │
│     )                                                                               │
│     client_key             = base64decode(                                          │
│       azurerm_kubernetes_cluster.main.kube_config[0].client_key                     │
│     )                                                                               │
│     cluster_ca_certificate = base64decode(                                          │
│       azurerm_kubernetes_cluster.main.kube_config[0].cluster_ca_certificate         │
│     )                                                                               │
│   }                                                                                 │
│                                                                                     │
└─────────────────────────────────────────────────────────────────────────────────────┘
```

## Creating Kubernetes Resources with Terraform

```
┌─────────────────────────────────────────────────────────────────────────────────────┐
│                     KUBERNETES RESOURCES IN TERRAFORM                                │
├─────────────────────────────────────────────────────────────────────────────────────┤
│                                                                                     │
│   NAMESPACE                                                                         │
│   ═════════                                                                         │
│                                                                                     │
│   resource "kubernetes_namespace" "app" {                                           │
│     metadata {                                                                      │
│       name = "my-application"                                                       │
│       labels = {                                                                    │
│         environment = "production"                                                  │
│       }                                                                             │
│     }                                                                               │
│   }                                                                                 │
│                                                                                     │
│   ─────────────────────────────────────────────────────────────────────────────     │
│                                                                                     │
│   DEPLOYMENT                                                                        │
│   ══════════                                                                        │
│                                                                                     │
│   resource "kubernetes_deployment" "nginx" {                                        │
│     metadata {                                                                      │
│       name      = "nginx"                                                           │
│       namespace = kubernetes_namespace.app.metadata[0].name                         │
│     }                                                                               │
│                                                                                     │
│     spec {                                                                          │
│       replicas = 3                                                                  │
│                                                                                     │
│       selector {                                                                    │
│         match_labels = {                                                            │
│           app = "nginx"                                                             │
│         }                                                                           │
│       }                                                                             │
│                                                                                     │
│       template {                                                                    │
│         metadata {                                                                  │
│           labels = {                                                                │
│             app = "nginx"                                                           │
│           }                                                                         │
│         }                                                                           │
│                                                                                     │
│         spec {                                                                      │
│           container {                                                               │
│             name  = "nginx"                                                         │
│             image = "nginx:1.25"                                                    │
│                                                                                     │
│             port {                                                                  │
│               container_port = 80                                                   │
│             }                                                                       │
│                                                                                     │
│             resources {                                                             │
│               requests = {                                                          │
│                 cpu    = "100m"                                                     │
│                 memory = "64Mi"                                                     │
│               }                                                                     │
│               limits = {                                                            │
│                 cpu    = "200m"                                                     │
│                 memory = "128Mi"                                                    │
│               }                                                                     │
│             }                                                                       │
│           }                                                                         │
│         }                                                                           │
│       }                                                                             │
│     }                                                                               │
│   }                                                                                 │
│                                                                                     │
│   ─────────────────────────────────────────────────────────────────────────────     │
│                                                                                     │
│   SERVICE                                                                           │
│   ═══════                                                                           │
│                                                                                     │
│   resource "kubernetes_service" "nginx" {                                           │
│     metadata {                                                                      │
│       name      = "nginx"                                                           │
│       namespace = kubernetes_namespace.app.metadata[0].name                         │
│     }                                                                               │
│                                                                                     │
│     spec {                                                                          │
│       selector = {                                                                  │
│         app = "nginx"                                                               │
│       }                                                                             │
│                                                                                     │
│       port {                                                                        │
│         port        = 80                                                            │
│         target_port = 80                                                            │
│       }                                                                             │
│                                                                                     │
│       type = "LoadBalancer"                                                         │
│     }                                                                               │
│   }                                                                                 │
│                                                                                     │
└─────────────────────────────────────────────────────────────────────────────────────┘
```

## Creating EKS Cluster with Terraform

See the `eks/` folder for a complete AWS EKS cluster example.

## Creating AKS Cluster with Terraform

See the `aks/` folder for a complete Azure AKS cluster example.

## Creating GKE Cluster with Terraform

See the `gke/` folder for a complete GCP GKE cluster example.

## Best Practices

```
┌─────────────────────────────────────────────────────────────────────────────────────┐
│                     TERRAFORM + K8S BEST PRACTICES                                   │
├─────────────────────────────────────────────────────────────────────────────────────┤
│                                                                                     │
│   1. SEPARATE CLUSTER AND WORKLOADS                                                 │
│      ─────────────────────────────────                                              │
│      • Cluster infrastructure in one state                                          │
│      • Applications in separate state                                               │
│      • Allows independent updates                                                   │
│                                                                                     │
│   2. USE HELM PROVIDER FOR COMPLEX APPS                                             │
│      ─────────────────────────────────────                                          │
│      • Helm charts for complex applications                                         │
│      • Terraform for simple resources                                               │
│                                                                                     │
│   3. MANAGE SECRETS CAREFULLY                                                       │
│      ───────────────────────────────                                                │
│      • Use external secret management (Vault, AWS Secrets Manager)                  │
│      • Don't store secrets in state                                                 │
│                                                                                     │
│   4. USE NAMESPACES                                                                 │
│      ─────────────────                                                              │
│      • Separate environments                                                        │
│      • Resource quotas per namespace                                                │
│                                                                                     │
│   5. IMPLEMENT RESOURCE LIMITS                                                      │
│      ─────────────────────────────                                                  │
│      • Always set requests and limits                                               │
│      • Prevents resource starvation                                                 │
│                                                                                     │
└─────────────────────────────────────────────────────────────────────────────────────┘
```

## Summary

```
┌─────────────────────────────────────────────────────────────────────────────────────┐
│                              MODULE 08 SUMMARY                                       │
├─────────────────────────────────────────────────────────────────────────────────────┤
│                                                                                     │
│   What You Learned:                                                                 │
│                                                                                     │
│   ✓ Why use Terraform with Kubernetes                                               │
│   ✓ Kubernetes provider configuration                                               │
│   ✓ Creating K8s resources (Namespace, Deployment, Service)                         │
│   ✓ Creating managed K8s clusters (EKS, AKS, GKE)                                   │
│   ✓ Best practices for Terraform + K8s                                              │
│                                                                                     │
└─────────────────────────────────────────────────────────────────────────────────────┘
```

## Next Steps

```bash
cd ../09_helm_charts
```

## Resources

- [Kubernetes Provider](https://registry.terraform.io/providers/hashicorp/kubernetes/latest/docs)
- [EKS Module](https://registry.terraform.io/modules/terraform-aws-modules/eks/aws/latest)
- [AKS Module](https://registry.terraform.io/modules/Azure/aks/azurerm/latest)
- [GKE Module](https://registry.terraform.io/modules/terraform-google-modules/kubernetes-engine/google/latest)
