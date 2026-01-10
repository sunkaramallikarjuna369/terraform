# Module 09: Helm Charts

```
╔══════════════════════════════════════════════════════════════════════════════════════╗
║                                                                                      ║
║   ██╗  ██╗███████╗██╗     ███╗   ███╗                                               ║
║   ██║  ██║██╔════╝██║     ████╗ ████║                                               ║
║   ███████║█████╗  ██║     ██╔████╔██║                                               ║
║   ██╔══██║██╔══╝  ██║     ██║╚██╔╝██║                                               ║
║   ██║  ██║███████╗███████╗██║ ╚═╝ ██║                                               ║
║   ╚═╝  ╚═╝╚══════╝╚══════╝╚═╝     ╚═╝                                               ║
║                                                                                      ║
║                    The Package Manager for Kubernetes                                ║
║                                                                                      ║
╚══════════════════════════════════════════════════════════════════════════════════════╝
```

## What is Helm?

```
┌─────────────────────────────────────────────────────────────────────────────────────┐
│                              HELM EXPLAINED                                          │
├─────────────────────────────────────────────────────────────────────────────────────┤
│                                                                                     │
│   Think of Helm like apt/yum/brew but for Kubernetes!                               │
│                                                                                     │
│   ┌─────────────────────────────────────────────────────────────────────────────┐   │
│   │                                                                             │   │
│   │   WITHOUT HELM                          WITH HELM                           │   │
│   │   ════════════                          ═════════                           │   │
│   │                                                                             │   │
│   │   kubectl apply -f deployment.yaml      helm install myapp ./mychart        │   │
│   │   kubectl apply -f service.yaml                                             │   │
│   │   kubectl apply -f configmap.yaml       ONE COMMAND!                        │   │
│   │   kubectl apply -f secret.yaml                                              │   │
│   │   kubectl apply -f ingress.yaml                                             │   │
│   │   kubectl apply -f pvc.yaml                                                 │   │
│   │   ...                                                                       │   │
│   │                                                                             │   │
│   │   MANY FILES!                                                               │   │
│   │                                                                             │   │
│   └─────────────────────────────────────────────────────────────────────────────┘   │
│                                                                                     │
│   Helm provides:                                                                    │
│   • Package management for K8s                                                      │
│   • Templating for YAML files                                                       │
│   • Release management (upgrade, rollback)                                          │
│   • Dependency management                                                           │
│   • Reusable configurations                                                         │
│                                                                                     │
└─────────────────────────────────────────────────────────────────────────────────────┘
```

## Helm Concepts

```
┌─────────────────────────────────────────────────────────────────────────────────────┐
│                              HELM CONCEPTS                                           │
├─────────────────────────────────────────────────────────────────────────────────────┤
│                                                                                     │
│   CHART                                                                             │
│   ═════                                                                             │
│   A package containing all K8s resource definitions                                 │
│                                                                                     │
│   ┌─────────────────────────────────────────────────────────────────────────────┐   │
│   │   mychart/                                                                  │   │
│   │   ├── Chart.yaml          # Chart metadata                                  │   │
│   │   ├── values.yaml         # Default configuration values                    │   │
│   │   ├── templates/          # K8s manifest templates                          │   │
│   │   │   ├── deployment.yaml                                                   │   │
│   │   │   ├── service.yaml                                                      │   │
│   │   │   ├── _helpers.tpl    # Template helpers                                │   │
│   │   │   └── NOTES.txt       # Post-install notes                              │   │
│   │   └── charts/             # Dependencies                                    │   │
│   └─────────────────────────────────────────────────────────────────────────────┘   │
│                                                                                     │
│   ─────────────────────────────────────────────────────────────────────────────     │
│                                                                                     │
│   RELEASE                                                                           │
│   ═══════                                                                           │
│   An instance of a chart running in a cluster                                       │
│                                                                                     │
│   ┌─────────────────────────────────────────────────────────────────────────────┐   │
│   │                                                                             │   │
│   │   Chart: nginx                                                              │   │
│   │        │                                                                    │   │
│   │        ├──▶ Release: nginx-prod (production namespace)                      │   │
│   │        │                                                                    │   │
│   │        ├──▶ Release: nginx-staging (staging namespace)                      │   │
│   │        │                                                                    │   │
│   │        └──▶ Release: nginx-dev (dev namespace)                              │   │
│   │                                                                             │   │
│   └─────────────────────────────────────────────────────────────────────────────┘   │
│                                                                                     │
│   ─────────────────────────────────────────────────────────────────────────────     │
│                                                                                     │
│   REPOSITORY                                                                        │
│   ══════════                                                                        │
│   A place where charts are stored and shared                                        │
│                                                                                     │
│   • Artifact Hub (https://artifacthub.io)                                           │
│   • Bitnami Charts                                                                  │
│   • Your own private repository                                                     │
│                                                                                     │
└─────────────────────────────────────────────────────────────────────────────────────┘
```

## Helm Commands

```
┌─────────────────────────────────────────────────────────────────────────────────────┐
│                              HELM COMMANDS                                           │
├─────────────────────────────────────────────────────────────────────────────────────┤
│                                                                                     │
│   REPOSITORY MANAGEMENT                                                             │
│   ═════════════════════                                                             │
│   helm repo add bitnami https://charts.bitnami.com/bitnami                          │
│   helm repo update                                                                  │
│   helm repo list                                                                    │
│   helm search repo nginx                                                            │
│                                                                                     │
│   ─────────────────────────────────────────────────────────────────────────────     │
│                                                                                     │
│   CHART MANAGEMENT                                                                  │
│   ════════════════                                                                  │
│   helm create mychart              # Create new chart                               │
│   helm package mychart             # Package chart                                  │
│   helm lint mychart                # Validate chart                                 │
│   helm template mychart            # Render templates locally                       │
│                                                                                     │
│   ─────────────────────────────────────────────────────────────────────────────     │
│                                                                                     │
│   RELEASE MANAGEMENT                                                                │
│   ══════════════════                                                                │
│   helm install myrelease bitnami/nginx                                              │
│   helm install myrelease ./mychart -f values.yaml                                   │
│   helm upgrade myrelease ./mychart                                                  │
│   helm rollback myrelease 1        # Rollback to revision 1                         │
│   helm uninstall myrelease                                                          │
│                                                                                     │
│   ─────────────────────────────────────────────────────────────────────────────     │
│                                                                                     │
│   INFORMATION                                                                       │
│   ═══════════                                                                       │
│   helm list                        # List releases                                  │
│   helm status myrelease            # Release status                                 │
│   helm history myrelease           # Release history                                │
│   helm get values myrelease        # Get release values                             │
│   helm get manifest myrelease      # Get release manifests                          │
│                                                                                     │
└─────────────────────────────────────────────────────────────────────────────────────┘
```

## Creating a Helm Chart

### Chart.yaml

```yaml
apiVersion: v2
name: myapp
description: A Helm chart for my application
type: application
version: 1.0.0
appVersion: "1.0.0"
maintainers:
  - name: DevOps Team
    email: devops@example.com
dependencies:
  - name: postgresql
    version: "12.x.x"
    repository: "https://charts.bitnami.com/bitnami"
    condition: postgresql.enabled
```

### values.yaml

```yaml
replicaCount: 3

image:
  repository: nginx
  tag: "1.25"
  pullPolicy: IfNotPresent

service:
  type: LoadBalancer
  port: 80

resources:
  requests:
    memory: "64Mi"
    cpu: "100m"
  limits:
    memory: "128Mi"
    cpu: "200m"

ingress:
  enabled: true
  className: nginx
  hosts:
    - host: myapp.example.com
      paths:
        - path: /
          pathType: Prefix

postgresql:
  enabled: true
  auth:
    database: myapp
```

### templates/deployment.yaml

```yaml
apiVersion: apps/v1
kind: Deployment
metadata:
  name: {{ include "myapp.fullname" . }}
  labels:
    {{- include "myapp.labels" . | nindent 4 }}
spec:
  replicas: {{ .Values.replicaCount }}
  selector:
    matchLabels:
      {{- include "myapp.selectorLabels" . | nindent 6 }}
  template:
    metadata:
      labels:
        {{- include "myapp.selectorLabels" . | nindent 8 }}
    spec:
      containers:
        - name: {{ .Chart.Name }}
          image: "{{ .Values.image.repository }}:{{ .Values.image.tag }}"
          imagePullPolicy: {{ .Values.image.pullPolicy }}
          ports:
            - name: http
              containerPort: 80
              protocol: TCP
          resources:
            {{- toYaml .Values.resources | nindent 12 }}
```

## Helm Provider in Terraform

```
┌─────────────────────────────────────────────────────────────────────────────────────┐
│                        HELM PROVIDER IN TERRAFORM                                    │
├─────────────────────────────────────────────────────────────────────────────────────┤
│                                                                                     │
│   terraform {                                                                       │
│     required_providers {                                                            │
│       helm = {                                                                      │
│         source  = "hashicorp/helm"                                                  │
│         version = ">= 2.0.0"                                                        │
│       }                                                                             │
│     }                                                                               │
│   }                                                                                 │
│                                                                                     │
│   provider "helm" {                                                                 │
│     kubernetes {                                                                    │
│       host                   = data.aws_eks_cluster.cluster.endpoint                │
│       cluster_ca_certificate = base64decode(                                        │
│         data.aws_eks_cluster.cluster.certificate_authority[0].data                  │
│       )                                                                             │
│       token = data.aws_eks_cluster_auth.cluster.token                               │
│     }                                                                               │
│   }                                                                                 │
│                                                                                     │
│   ─────────────────────────────────────────────────────────────────────────────     │
│                                                                                     │
│   INSTALLING CHARTS WITH TERRAFORM                                                  │
│   ════════════════════════════════                                                  │
│                                                                                     │
│   resource "helm_release" "nginx" {                                                 │
│     name       = "nginx"                                                            │
│     repository = "https://charts.bitnami.com/bitnami"                               │
│     chart      = "nginx"                                                            │
│     version    = "15.0.0"                                                           │
│     namespace  = "default"                                                          │
│                                                                                     │
│     set {                                                                           │
│       name  = "replicaCount"                                                        │
│       value = "3"                                                                   │
│     }                                                                               │
│                                                                                     │
│     set {                                                                           │
│       name  = "service.type"                                                        │
│       value = "LoadBalancer"                                                        │
│     }                                                                               │
│                                                                                     │
│     values = [                                                                      │
│       file("${path.module}/values.yaml")                                            │
│     ]                                                                               │
│   }                                                                                 │
│                                                                                     │
└─────────────────────────────────────────────────────────────────────────────────────┘
```

## Popular Helm Charts

```
┌─────────────────────────────────────────────────────────────────────────────────────┐
│                           POPULAR HELM CHARTS                                        │
├─────────────────────────────────────────────────────────────────────────────────────┤
│                                                                                     │
│   INGRESS CONTROLLERS                                                               │
│   ═══════════════════                                                               │
│   • ingress-nginx                 - NGINX Ingress Controller                        │
│   • traefik                       - Traefik Ingress Controller                      │
│                                                                                     │
│   MONITORING                                                                        │
│   ══════════                                                                        │
│   • prometheus                    - Monitoring and alerting                         │
│   • grafana                       - Visualization                                   │
│   • kube-prometheus-stack         - Complete monitoring stack                       │
│                                                                                     │
│   DATABASES                                                                         │
│   ═════════                                                                         │
│   • postgresql                    - PostgreSQL database                             │
│   • mysql                         - MySQL database                                  │
│   • redis                         - Redis cache                                     │
│   • mongodb                       - MongoDB database                                │
│                                                                                     │
│   CI/CD                                                                             │
│   ═════                                                                             │
│   • jenkins                       - CI/CD server                                    │
│   • argocd                        - GitOps CD                                       │
│   • gitlab-runner                 - GitLab CI runner                                │
│                                                                                     │
│   SECURITY                                                                          │
│   ════════                                                                          │
│   • cert-manager                  - TLS certificate management                      │
│   • external-secrets              - External secret management                      │
│   • vault                         - HashiCorp Vault                                 │
│                                                                                     │
└─────────────────────────────────────────────────────────────────────────────────────┘
```

## Hands-On Examples

See the `charts/` folder for complete Helm chart examples and the `terraform/` folder for Terraform + Helm examples.

## Summary

```
┌─────────────────────────────────────────────────────────────────────────────────────┐
│                              MODULE 09 SUMMARY                                       │
├─────────────────────────────────────────────────────────────────────────────────────┤
│                                                                                     │
│   What You Learned:                                                                 │
│                                                                                     │
│   ✓ What Helm is and why to use it                                                  │
│   ✓ Helm concepts (Chart, Release, Repository)                                      │
│   ✓ Helm commands                                                                   │
│   ✓ Creating Helm charts                                                            │
│   ✓ Helm provider in Terraform                                                      │
│   ✓ Popular Helm charts                                                             │
│                                                                                     │
└─────────────────────────────────────────────────────────────────────────────────────┘
```

## Next Steps

```bash
cd ../10_multicloud
```

## Resources

- [Helm Documentation](https://helm.sh/docs/)
- [Artifact Hub](https://artifacthub.io/)
- [Helm Provider](https://registry.terraform.io/providers/hashicorp/helm/latest/docs)
