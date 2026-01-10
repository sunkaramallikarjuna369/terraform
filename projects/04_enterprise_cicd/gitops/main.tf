terraform {
  required_providers {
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

resource "kubernetes_namespace" "argocd" {
  metadata {
    name = var.argocd_namespace

    labels = {
      name        = var.argocd_namespace
      environment = var.environment
      managed_by  = "terraform"
    }
  }
}

resource "helm_release" "argocd" {
  name       = "argocd"
  repository = "https://argoproj.github.io/argo-helm"
  chart      = "argo-cd"
  version    = var.argocd_version
  namespace  = kubernetes_namespace.argocd.metadata[0].name

  set {
    name  = "server.service.type"
    value = "LoadBalancer"
  }

  set {
    name  = "server.extraArgs[0]"
    value = "--insecure"
  }

  set {
    name  = "configs.params.server\\.insecure"
    value = "true"
  }

  values = [
    <<-EOT
    server:
      replicas: 2
      autoscaling:
        enabled: true
        minReplicas: 2
        maxReplicas: 5
      resources:
        requests:
          cpu: 100m
          memory: 128Mi
        limits:
          cpu: 500m
          memory: 512Mi
    
    controller:
      replicas: 1
      resources:
        requests:
          cpu: 250m
          memory: 256Mi
        limits:
          cpu: 1000m
          memory: 1Gi
    
    repoServer:
      replicas: 2
      autoscaling:
        enabled: true
        minReplicas: 2
        maxReplicas: 5
      resources:
        requests:
          cpu: 100m
          memory: 128Mi
        limits:
          cpu: 500m
          memory: 512Mi
    
    applicationSet:
      enabled: true
      replicas: 2
    
    notifications:
      enabled: true
    EOT
  ]
}

resource "kubernetes_namespace" "environments" {
  for_each = { for env in var.environments : env.name => env }

  metadata {
    name = each.value.namespace

    labels = {
      name        = each.value.name
      environment = each.value.name
      managed_by  = "argocd"
    }
  }

  depends_on = [helm_release.argocd]
}

resource "kubernetes_manifest" "argocd_project" {
  manifest = {
    apiVersion = "argoproj.io/v1alpha1"
    kind       = "AppProject"
    metadata = {
      name      = var.project_name
      namespace = var.argocd_namespace
    }
    spec = {
      description = "Project for ${var.project_name}"
      sourceRepos = ["*"]
      destinations = [
        for env in var.environments : {
          namespace = env.namespace
          server    = "https://kubernetes.default.svc"
        }
      ]
      clusterResourceWhitelist = [
        {
          group = "*"
          kind  = "*"
        }
      ]
    }
  }

  depends_on = [helm_release.argocd]
}

resource "kubernetes_manifest" "argocd_applications" {
  for_each = { for env in var.environments : env.name => env }

  manifest = {
    apiVersion = "argoproj.io/v1alpha1"
    kind       = "Application"
    metadata = {
      name      = "${var.project_name}-${each.value.name}"
      namespace = var.argocd_namespace
    }
    spec = {
      project = var.project_name
      source = {
        repoURL        = var.github_repo
        targetRevision = each.value.name == "production" ? "main" : each.value.name
        path           = "k8s/${each.value.name}"
      }
      destination = {
        server    = "https://kubernetes.default.svc"
        namespace = each.value.namespace
      }
      syncPolicy = each.value.auto_sync ? {
        automated = {
          prune    = true
          selfHeal = true
        }
        syncOptions = ["CreateNamespace=true"]
      } : null
    }
  }

  depends_on = [kubernetes_manifest.argocd_project]
}
