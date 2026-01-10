# Module 07: Kubernetes Basics

```
╔══════════════════════════════════════════════════════════════════════════════════════╗
║                                                                                      ║
║   ██╗  ██╗██╗   ██╗██████╗ ███████╗██████╗ ███╗   ██╗███████╗████████╗███████╗███████╗║
║   ██║ ██╔╝██║   ██║██╔══██╗██╔════╝██╔══██╗████╗  ██║██╔════╝╚══██╔══╝██╔════╝██╔════╝║
║   █████╔╝ ██║   ██║██████╔╝█████╗  ██████╔╝██╔██╗ ██║█████╗     ██║   █████╗  ███████╗║
║   ██╔═██╗ ██║   ██║██╔══██╗██╔══╝  ██╔══██╗██║╚██╗██║██╔══╝     ██║   ██╔══╝  ╚════██║║
║   ██║  ██╗╚██████╔╝██████╔╝███████╗██║  ██║██║ ╚████║███████╗   ██║   ███████╗███████║║
║   ╚═╝  ╚═╝ ╚═════╝ ╚═════╝ ╚══════╝╚═╝  ╚═╝╚═╝  ╚═══╝╚══════╝   ╚═╝   ╚══════╝╚══════╝║
║                                                                                      ║
║                    Container Orchestration Fundamentals                              ║
║                                                                                      ║
╚══════════════════════════════════════════════════════════════════════════════════════╝
```

## What is Kubernetes?

```
┌─────────────────────────────────────────────────────────────────────────────────────┐
│                           KUBERNETES EXPLAINED                                       │
├─────────────────────────────────────────────────────────────────────────────────────┤
│                                                                                     │
│   Think of Kubernetes as a CONDUCTOR for your containers!                           │
│                                                                                     │
│   ┌─────────────────────────────────────────────────────────────────────────────┐   │
│   │                                                                             │   │
│   │   WITHOUT KUBERNETES                   WITH KUBERNETES                      │   │
│   │   ══════════════════                   ════════════════                     │   │
│   │                                                                             │   │
│   │   ┌─────┐ ┌─────┐ ┌─────┐             ┌─────────────────────────────────┐   │   │
│   │   │ App │ │ App │ │ App │             │      KUBERNETES CLUSTER         │   │   │
│   │   │  1  │ │  2  │ │  3  │             │                                 │   │   │
│   │   └──┬──┘ └──┬──┘ └──┬──┘             │  ┌─────┐ ┌─────┐ ┌─────┐       │   │   │
│   │      │       │       │                │  │ App │ │ App │ │ App │       │   │   │
│   │      ▼       ▼       ▼                │  │  1  │ │  2  │ │  3  │       │   │   │
│   │   Manual deployment                   │  └─────┘ └─────┘ └─────┘       │   │   │
│   │   Manual scaling                      │                                 │   │   │
│   │   Manual recovery                     │  Auto-deploy, scale, heal       │   │   │
│   │                                       │                                 │   │   │
│   │   CHAOS!                              └─────────────────────────────────┘   │   │
│   │                                                                             │   │
│   │                                       ORCHESTRATED!                         │   │
│   │                                                                             │   │
│   └─────────────────────────────────────────────────────────────────────────────┘   │
│                                                                                     │
│   Kubernetes (K8s) provides:                                                        │
│   • Container orchestration                                                         │
│   • Automatic scaling                                                               │
│   • Self-healing (restarts failed containers)                                       │
│   • Load balancing                                                                  │
│   • Rolling updates                                                                 │
│   • Secret management                                                               │
│                                                                                     │
└─────────────────────────────────────────────────────────────────────────────────────┘
```

## Kubernetes Architecture

```
┌─────────────────────────────────────────────────────────────────────────────────────┐
│                           KUBERNETES ARCHITECTURE                                    │
├─────────────────────────────────────────────────────────────────────────────────────┤
│                                                                                     │
│   ┌─────────────────────────────────────────────────────────────────────────────┐   │
│   │                         CONTROL PLANE (Master)                              │   │
│   │                                                                             │   │
│   │   ┌─────────────┐  ┌─────────────┐  ┌─────────────┐  ┌─────────────┐       │   │
│   │   │ API Server  │  │  Scheduler  │  │ Controller  │  │    etcd     │       │   │
│   │   │             │  │             │  │  Manager    │  │             │       │   │
│   │   │ Entry point │  │ Assigns pods│  │ Maintains   │  │ Key-value   │       │   │
│   │   │ for all     │  │ to nodes    │  │ desired     │  │ store for   │       │   │
│   │   │ operations  │  │             │  │ state       │  │ cluster     │       │   │
│   │   └─────────────┘  └─────────────┘  └─────────────┘  └─────────────┘       │   │
│   │                                                                             │   │
│   └─────────────────────────────────────────────────────────────────────────────┘   │
│                                       │                                             │
│                                       │ API                                         │
│                                       ▼                                             │
│   ┌─────────────────────────────────────────────────────────────────────────────┐   │
│   │                           WORKER NODES                                      │   │
│   │                                                                             │   │
│   │   ┌─────────────────────────┐     ┌─────────────────────────┐              │   │
│   │   │       NODE 1            │     │       NODE 2            │              │   │
│   │   │                         │     │                         │              │   │
│   │   │  ┌───────┐ ┌───────┐   │     │  ┌───────┐ ┌───────┐   │              │   │
│   │   │  │ Pod 1 │ │ Pod 2 │   │     │  │ Pod 3 │ │ Pod 4 │   │              │   │
│   │   │  └───────┘ └───────┘   │     │  └───────┘ └───────┘   │              │   │
│   │   │                         │     │                         │              │   │
│   │   │  ┌─────────────────┐   │     │  ┌─────────────────┐   │              │   │
│   │   │  │    kubelet      │   │     │  │    kubelet      │   │              │   │
│   │   │  │ (Node agent)    │   │     │  │ (Node agent)    │   │              │   │
│   │   │  └─────────────────┘   │     │  └─────────────────┘   │              │   │
│   │   │                         │     │                         │              │   │
│   │   │  ┌─────────────────┐   │     │  ┌─────────────────┐   │              │   │
│   │   │  │   kube-proxy    │   │     │  │   kube-proxy    │   │              │   │
│   │   │  │ (Networking)    │   │     │  │ (Networking)    │   │              │   │
│   │   │  └─────────────────┘   │     │  └─────────────────┘   │              │   │
│   │   │                         │     │                         │              │   │
│   │   └─────────────────────────┘     └─────────────────────────┘              │   │
│   │                                                                             │   │
│   └─────────────────────────────────────────────────────────────────────────────┘   │
│                                                                                     │
└─────────────────────────────────────────────────────────────────────────────────────┘
```

## Core Kubernetes Objects

```
┌─────────────────────────────────────────────────────────────────────────────────────┐
│                           KUBERNETES OBJECTS                                         │
├─────────────────────────────────────────────────────────────────────────────────────┤
│                                                                                     │
│   POD - The smallest deployable unit                                                │
│   ═══════════════════════════════════                                               │
│                                                                                     │
│   ┌─────────────────────────────────────────────────────────────────────────────┐   │
│   │                              POD                                            │   │
│   │   ┌─────────────────────────────────────────────────────────────────────┐   │   │
│   │   │                                                                     │   │   │
│   │   │   ┌─────────────┐    ┌─────────────┐                               │   │   │
│   │   │   │ Container 1 │    │ Container 2 │    (Usually 1 container)      │   │   │
│   │   │   │   (App)     │    │  (Sidecar)  │                               │   │   │
│   │   │   └─────────────┘    └─────────────┘                               │   │   │
│   │   │                                                                     │   │   │
│   │   │   Shared: Network (IP), Storage (Volumes)                          │   │   │
│   │   │                                                                     │   │   │
│   │   └─────────────────────────────────────────────────────────────────────┘   │   │
│   └─────────────────────────────────────────────────────────────────────────────┘   │
│                                                                                     │
│   ─────────────────────────────────────────────────────────────────────────────     │
│                                                                                     │
│   DEPLOYMENT - Manages Pods                                                         │
│   ═════════════════════════                                                         │
│                                                                                     │
│   ┌─────────────────────────────────────────────────────────────────────────────┐   │
│   │                           DEPLOYMENT                                        │   │
│   │                                                                             │   │
│   │   Desired: 3 replicas                                                       │   │
│   │                                                                             │   │
│   │   ┌─────────┐     ┌─────────┐     ┌─────────┐                              │   │
│   │   │  Pod 1  │     │  Pod 2  │     │  Pod 3  │                              │   │
│   │   │  nginx  │     │  nginx  │     │  nginx  │                              │   │
│   │   └─────────┘     └─────────┘     └─────────┘                              │   │
│   │                                                                             │   │
│   │   Features: Rolling updates, Rollback, Scaling                              │   │
│   │                                                                             │   │
│   └─────────────────────────────────────────────────────────────────────────────┘   │
│                                                                                     │
│   ─────────────────────────────────────────────────────────────────────────────     │
│                                                                                     │
│   SERVICE - Exposes Pods                                                            │
│   ══════════════════════                                                            │
│                                                                                     │
│   ┌─────────────────────────────────────────────────────────────────────────────┐   │
│   │                                                                             │   │
│   │   Internet ──▶ SERVICE (LoadBalancer) ──▶ ┌─────────┐                      │   │
│   │                    │                      │  Pod 1  │                      │   │
│   │                    ├─────────────────────▶│         │                      │   │
│   │                    │                      └─────────┘                      │   │
│   │                    │                      ┌─────────┐                      │   │
│   │                    ├─────────────────────▶│  Pod 2  │                      │   │
│   │                    │                      │         │                      │   │
│   │                    │                      └─────────┘                      │   │
│   │                    │                      ┌─────────┐                      │   │
│   │                    └─────────────────────▶│  Pod 3  │                      │   │
│   │                                           │         │                      │   │
│   │                                           └─────────┘                      │   │
│   │                                                                             │   │
│   │   Service Types:                                                            │   │
│   │   • ClusterIP (internal only)                                               │   │
│   │   • NodePort (expose on node port)                                          │   │
│   │   • LoadBalancer (cloud load balancer)                                      │   │
│   │   • ExternalName (DNS alias)                                                │   │
│   │                                                                             │   │
│   └─────────────────────────────────────────────────────────────────────────────┘   │
│                                                                                     │
└─────────────────────────────────────────────────────────────────────────────────────┘
```

## More Kubernetes Objects

```
┌─────────────────────────────────────────────────────────────────────────────────────┐
│                        MORE KUBERNETES OBJECTS                                       │
├─────────────────────────────────────────────────────────────────────────────────────┤
│                                                                                     │
│   CONFIGMAP - Store configuration                                                   │
│   ═══════════════════════════════                                                   │
│                                                                                     │
│   apiVersion: v1                                                                    │
│   kind: ConfigMap                                                                   │
│   metadata:                                                                         │
│     name: app-config                                                                │
│   data:                                                                             │
│     DATABASE_HOST: "db.example.com"                                                 │
│     LOG_LEVEL: "info"                                                               │
│                                                                                     │
│   ─────────────────────────────────────────────────────────────────────────────     │
│                                                                                     │
│   SECRET - Store sensitive data                                                     │
│   ═════════════════════════════                                                     │
│                                                                                     │
│   apiVersion: v1                                                                    │
│   kind: Secret                                                                      │
│   metadata:                                                                         │
│     name: db-credentials                                                            │
│   type: Opaque                                                                      │
│   data:                                                                             │
│     username: YWRtaW4=        # base64 encoded                                      │
│     password: cGFzc3dvcmQ=    # base64 encoded                                      │
│                                                                                     │
│   ─────────────────────────────────────────────────────────────────────────────     │
│                                                                                     │
│   NAMESPACE - Virtual clusters                                                      │
│   ════════════════════════════                                                      │
│                                                                                     │
│   ┌─────────────────────────────────────────────────────────────────────────────┐   │
│   │                         KUBERNETES CLUSTER                                  │   │
│   │                                                                             │   │
│   │   ┌─────────────────┐  ┌─────────────────┐  ┌─────────────────┐            │   │
│   │   │   Namespace:    │  │   Namespace:    │  │   Namespace:    │            │   │
│   │   │   development   │  │    staging      │  │   production    │            │   │
│   │   │                 │  │                 │  │                 │            │   │
│   │   │  ┌───┐ ┌───┐   │  │  ┌───┐ ┌───┐   │  │  ┌───┐ ┌───┐   │            │   │
│   │   │  │Pod│ │Pod│   │  │  │Pod│ │Pod│   │  │  │Pod│ │Pod│   │            │   │
│   │   │  └───┘ └───┘   │  │  └───┘ └───┘   │  │  └───┘ └───┘   │            │   │
│   │   │                 │  │                 │  │                 │            │   │
│   │   └─────────────────┘  └─────────────────┘  └─────────────────┘            │   │
│   │                                                                             │   │
│   └─────────────────────────────────────────────────────────────────────────────┘   │
│                                                                                     │
│   ─────────────────────────────────────────────────────────────────────────────     │
│                                                                                     │
│   INGRESS - HTTP routing                                                            │
│   ══════════════════════                                                            │
│                                                                                     │
│   ┌─────────────────────────────────────────────────────────────────────────────┐   │
│   │                                                                             │   │
│   │   Internet ──▶ INGRESS ──┬── /api    ──▶ api-service                       │   │
│   │                          │                                                  │   │
│   │                          ├── /web    ──▶ web-service                       │   │
│   │                          │                                                  │   │
│   │                          └── /admin  ──▶ admin-service                     │   │
│   │                                                                             │   │
│   └─────────────────────────────────────────────────────────────────────────────┘   │
│                                                                                     │
└─────────────────────────────────────────────────────────────────────────────────────┘
```

## kubectl Commands

```
┌─────────────────────────────────────────────────────────────────────────────────────┐
│                           KUBECTL COMMANDS                                           │
├─────────────────────────────────────────────────────────────────────────────────────┤
│                                                                                     │
│   CLUSTER INFO                                                                      │
│   ════════════                                                                      │
│   kubectl cluster-info                    # Cluster information                     │
│   kubectl get nodes                       # List nodes                              │
│   kubectl get namespaces                  # List namespaces                         │
│                                                                                     │
│   ─────────────────────────────────────────────────────────────────────────────     │
│                                                                                     │
│   PODS                                                                              │
│   ════                                                                              │
│   kubectl get pods                        # List pods                               │
│   kubectl get pods -o wide                # More details                            │
│   kubectl describe pod <name>             # Pod details                             │
│   kubectl logs <pod-name>                 # Pod logs                                │
│   kubectl exec -it <pod> -- /bin/bash     # Shell into pod                          │
│   kubectl delete pod <name>               # Delete pod                              │
│                                                                                     │
│   ─────────────────────────────────────────────────────────────────────────────     │
│                                                                                     │
│   DEPLOYMENTS                                                                       │
│   ═══════════                                                                       │
│   kubectl get deployments                 # List deployments                        │
│   kubectl create deployment nginx --image=nginx                                     │
│   kubectl scale deployment nginx --replicas=3                                       │
│   kubectl rollout status deployment nginx                                           │
│   kubectl rollout undo deployment nginx   # Rollback                                │
│                                                                                     │
│   ─────────────────────────────────────────────────────────────────────────────     │
│                                                                                     │
│   SERVICES                                                                          │
│   ════════                                                                          │
│   kubectl get services                    # List services                           │
│   kubectl expose deployment nginx --port=80 --type=LoadBalancer                     │
│   kubectl delete service nginx                                                      │
│                                                                                     │
│   ─────────────────────────────────────────────────────────────────────────────     │
│                                                                                     │
│   APPLY MANIFESTS                                                                   │
│   ═══════════════                                                                   │
│   kubectl apply -f deployment.yaml        # Create/update from file                 │
│   kubectl delete -f deployment.yaml       # Delete from file                        │
│   kubectl apply -f ./manifests/           # Apply all files in directory            │
│                                                                                     │
└─────────────────────────────────────────────────────────────────────────────────────┘
```

## YAML Manifests

### Pod

```yaml
apiVersion: v1
kind: Pod
metadata:
  name: nginx-pod
  labels:
    app: nginx
spec:
  containers:
  - name: nginx
    image: nginx:latest
    ports:
    - containerPort: 80
```

### Deployment

```yaml
apiVersion: apps/v1
kind: Deployment
metadata:
  name: nginx-deployment
spec:
  replicas: 3
  selector:
    matchLabels:
      app: nginx
  template:
    metadata:
      labels:
        app: nginx
    spec:
      containers:
      - name: nginx
        image: nginx:latest
        ports:
        - containerPort: 80
        resources:
          requests:
            memory: "64Mi"
            cpu: "250m"
          limits:
            memory: "128Mi"
            cpu: "500m"
```

### Service

```yaml
apiVersion: v1
kind: Service
metadata:
  name: nginx-service
spec:
  selector:
    app: nginx
  ports:
  - port: 80
    targetPort: 80
  type: LoadBalancer
```

## Managed Kubernetes Services

```
┌─────────────────────────────────────────────────────────────────────────────────────┐
│                        MANAGED KUBERNETES SERVICES                                   │
├─────────────────────────────────────────────────────────────────────────────────────┤
│                                                                                     │
│   ┌─────────────────┐   ┌─────────────────┐   ┌─────────────────┐                   │
│   │      AWS        │   │     AZURE       │   │      GCP        │                   │
│   │                 │   │                 │   │                 │                   │
│   │      EKS        │   │      AKS        │   │      GKE        │                   │
│   │                 │   │                 │   │                 │                   │
│   │  Elastic        │   │  Azure          │   │  Google         │                   │
│   │  Kubernetes     │   │  Kubernetes     │   │  Kubernetes     │                   │
│   │  Service        │   │  Service        │   │  Engine         │                   │
│   │                 │   │                 │   │                 │                   │
│   └─────────────────┘   └─────────────────┘   └─────────────────┘                   │
│                                                                                     │
│   Benefits of Managed K8s:                                                          │
│   • Control plane managed by cloud provider                                         │
│   • Automatic upgrades                                                              │
│   • Integrated with cloud services                                                  │
│   • High availability built-in                                                      │
│   • Pay only for worker nodes                                                       │
│                                                                                     │
└─────────────────────────────────────────────────────────────────────────────────────┘
```

## Summary

```
┌─────────────────────────────────────────────────────────────────────────────────────┐
│                              MODULE 07 SUMMARY                                       │
├─────────────────────────────────────────────────────────────────────────────────────┤
│                                                                                     │
│   What You Learned:                                                                 │
│                                                                                     │
│   ✓ What Kubernetes is and why it's used                                            │
│   ✓ Kubernetes architecture (Control Plane, Worker Nodes)                           │
│   ✓ Core objects (Pod, Deployment, Service)                                         │
│   ✓ Configuration objects (ConfigMap, Secret)                                       │
│   ✓ Namespaces and Ingress                                                          │
│   ✓ kubectl commands                                                                │
│   ✓ YAML manifests                                                                  │
│   ✓ Managed Kubernetes services (EKS, AKS, GKE)                                     │
│                                                                                     │
└─────────────────────────────────────────────────────────────────────────────────────┘
```

## Next Steps

```bash
cd ../08_terraform_kubernetes
```

## Resources

- [Kubernetes Documentation](https://kubernetes.io/docs/)
- [kubectl Cheat Sheet](https://kubernetes.io/docs/reference/kubectl/cheatsheet/)
- [Kubernetes Basics Tutorial](https://kubernetes.io/docs/tutorials/kubernetes-basics/)
