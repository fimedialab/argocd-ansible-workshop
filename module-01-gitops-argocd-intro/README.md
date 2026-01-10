# Module 1: GitOps Principles & ArgoCD Introduction

## Module Overview

Welcome to Module 1! This module introduces you to GitOps principles and ArgoCD, the leading GitOps continuous delivery tool for Kubernetes. You'll learn the fundamental concepts of GitOps, understand how ArgoCD works, and deploy your first application using the GitOps workflow.

## Learning Objectives

By the end of this module, you will be able to:

- ✅ Explain the four principles of GitOps
- ✅ Understand the benefits of GitOps over traditional CD approaches
- ✅ Describe ArgoCD's architecture and core components
- ✅ Install and configure ArgoCD in a Kubernetes cluster
- ✅ Deploy applications using ArgoCD via UI and CLI
- ✅ Implement automated sync and self-healing
- ✅ Troubleshoot common ArgoCD issues

## Prerequisites

### Required Knowledge
- Basic Kubernetes concepts (Pods, Deployments, Services)
- Git basics (clone, commit, push, pull)
- YAML syntax
- Command line fundamentals

### Required Tools
- Docker Desktop (or Docker Engine)
- kubectl
- kind or minikube
- Git
- Text editor

**Setup:** If you haven't set up your environment yet, see [Setup Guide](../docs/01-setup-guide.md).

## Estimated Time

**Total:** 2-3 hours
- Lecture/Reading: 45 minutes
- Hands-on Labs: 60-90 minutes
- Exercises: 30 minutes

## Module Structure

### 📖 [Lecture Notes](lecture-notes.md)
Comprehensive theoretical content covering:
- What is GitOps?
- GitOps principles and benefits
- ArgoCD architecture
- Key concepts and terminology

### 🔬 [Lab Guide](lab-guide.md)
Hands-on exercises including:
- Lab 1: Set up local Kubernetes cluster
- Lab 2: Install ArgoCD
- Lab 3: Deploy your first application
- Challenge exercises

### 📂 Setup Files
- `setup/kind-cluster.yaml` - Kind cluster configuration
- `setup/install-argocd.sh` - ArgoCD installation script

### 💡 Examples
- `examples/nginx-app/` - Sample application for GitOps deployment
  - `deployment.yaml` - Kubernetes Deployment manifest
  - `service.yaml` - Kubernetes Service manifest
  - `argocd-application.yaml` - ArgoCD Application definition

### ✅ Solutions
- `solutions/exercise-01-solution.md` - Detailed exercise solutions

## Getting Started

### Step 1: Read the Lecture Notes

Start by reading the [lecture-notes.md](lecture-notes.md) to understand the theory behind GitOps and ArgoCD.

### Step 2: Complete the Labs

Follow the [lab-guide.md](lab-guide.md) to get hands-on experience:

```bash
# Quick start - automated setup
cd module-01-gitops-argocd-intro
bash setup/install-argocd.sh
```

### Step 3: Practice with Examples

Explore and modify the example applications in the `examples/` directory.

### Step 4: Complete Challenge Exercises

Test your understanding with the challenge exercises in the lab guide.

## Key Concepts Covered

### GitOps Principles
1. **Declarative** - The entire system is described declaratively
2. **Versioned and Immutable** - The canonical desired state is versioned in Git
3. **Pulled Automatically** - Software agents automatically pull the desired state
4. **Continuously Reconciled** - Software agents continuously observe actual state and reconcile differences

### ArgoCD Core Components
- **API Server** - Exposes API for UI, CLI, and webhooks
- **Repository Server** - Maintains local cache of Git repos
- **Application Controller** - Monitors applications and reconciles state
- **Redis** - Caching and temporary storage
- **Dex** - Identity service for SSO (optional)

### ArgoCD Key Concepts
- **Application** - A group of Kubernetes resources defined in a Git repository
- **Project** - Logical grouping of applications with access controls
- **Sync** - Process of applying Git state to cluster
- **Health** - Status of Kubernetes resources (Healthy, Progressing, Degraded)
- **Sync Status** - Comparison between Git and cluster (Synced, OutOfSync)

## Common Commands

### Kind Cluster
```bash
# Create cluster
kind create cluster --config setup/kind-cluster.yaml

# Delete cluster
kind delete cluster --name argocd-workshop

# List clusters
kind get clusters
```

### ArgoCD
```bash
# Get admin password
kubectl -n argocd get secret argocd-initial-admin-secret -o jsonpath="{.data.password}" | base64 -d

# Port forward to UI
kubectl port-forward svc/argocd-server -n argocd 8080:443

# Login via CLI
argocd login localhost:8080 --insecure

# List applications
argocd app list

# Create application
kubectl apply -f examples/nginx-app/argocd-application.yaml

# Sync application
argocd app sync nginx-app

# Get application details
argocd app get nginx-app
```

## Troubleshooting

### ArgoCD Pods Not Starting
```bash
# Check pod status
kubectl get pods -n argocd

# Describe pod for details
kubectl describe pod <pod-name> -n argocd

# Check logs
kubectl logs <pod-name> -n argocd
```

### Application Won't Sync
```bash
# Check application status
argocd app get <app-name>

# Manual sync
argocd app sync <app-name>

# Force sync (use with caution)
argocd app sync <app-name> --force
```

### Cannot Access UI
```bash
# Verify port-forward is running
ps aux | grep port-forward

# Verify service exists
kubectl get svc -n argocd argocd-server

# Try different port
kubectl port-forward svc/argocd-server -n argocd 9090:443
```

## Additional Resources

- [ArgoCD Official Documentation](https://argo-cd.readthedocs.io/)
- [GitOps Principles](https://opengitops.dev/)
- [ArgoCD Best Practices](https://argo-cd.readthedocs.io/en/stable/user-guide/best_practices/)
- [CNCF ArgoCD Project](https://www.cncf.io/projects/argo/)

## What's Next?

After completing this module, you'll be ready for:

**[Module 2: Deployment Patterns](../module-02-deployment-patterns/README.md)**
- Learn different deployment methods (raw YAML, Helm, Kustomize)
- Manage multi-environment deployments
- Understand when to use each pattern

## Assessment

Test your knowledge:

1. What are the four principles of GitOps?
2. What is the difference between Sync Status and Health Status in ArgoCD?
3. Which ArgoCD component is responsible for monitoring Git repositories?
4. What happens when you enable auto-sync with self-heal?
5. How does ArgoCD detect drift between Git and cluster state?

Answers can be found in the lecture notes and by experimenting with the labs.

## Feedback

Found an issue or have a suggestion? Please open an issue in the repository!

---

**Ready to start?** Head to [Lecture Notes](lecture-notes.md) to begin your learning journey!
