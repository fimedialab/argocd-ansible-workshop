# ArgoCD & Ansible Workshop - Project Setup Specification for Claude Code

## Project Overview
Create a comprehensive GitHub repository for a hands-on learning workshop covering ArgoCD (GitOps) and Ansible automation. The workshop is structured as 8 progressive modules with hands-on labs, examples, and exercises.

## Repository Name
`argocd-ansible-workshop`

## Project Structure

```
argocd-ansible-workshop/
├── README.md
├── LICENSE (MIT)
├── .gitignore
├── docs/
│   ├── 00-prerequisites.md
│   ├── 01-setup-guide.md
│   └── workshop-outline.md
│
├── module-01-gitops-argocd-intro/
│   ├── README.md
│   ├── lecture-notes.md
│   ├── lab-guide.md
│   ├── setup/
│   │   ├── kind-cluster.yaml
│   │   └── install-argocd.sh
│   ├── examples/
│   │   └── nginx-app/
│   │       ├── deployment.yaml
│   │       ├── service.yaml
│   │       └── argocd-application.yaml
│   └── solutions/
│       └── exercise-01-solution.md
│
├── module-02-deployment-patterns/
│   ├── README.md
│   ├── lecture-notes.md
│   ├── lab-guide.md
│   ├── examples/
│   │   ├── raw-yaml/
│   │   │   ├── deployment.yaml
│   │   │   └── service.yaml
│   │   ├── helm-app/
│   │   │   ├── Chart.yaml
│   │   │   ├── values.yaml
│   │   │   ├── values-dev.yaml
│   │   │   ├── values-prod.yaml
│   │   │   └── templates/
│   │   │       ├── deployment.yaml
│   │   │       ├── service.yaml
│   │   │       └── configmap.yaml
│   │   └── kustomize-app/
│   │       ├── base/
│   │       │   ├── kustomization.yaml
│   │       │   ├── deployment.yaml
│   │       │   └── service.yaml
│   │       └── overlays/
│   │           ├── dev/
│   │           │   └── kustomization.yaml
│   │           └── prod/
│   │               └── kustomization.yaml
│   └── exercises/
│       ├── exercise-01.md
│       └── exercise-02.md
│
├── module-03-advanced-patterns/
│   ├── README.md
│   ├── lecture-notes.md
│   ├── lab-guide.md
│   ├── examples/
│   │   ├── app-of-apps/
│   │   │   ├── root-app.yaml
│   │   │   └── apps/
│   │   │       ├── app1.yaml
│   │   │       └── app2.yaml
│   │   ├── applicationsets/
│   │   │   ├── list-generator.yaml
│   │   │   ├── git-generator.yaml
│   │   │   └── cluster-generator.yaml
│   │   └── rbac/
│   │       ├── appproject.yaml
│   │       └── rbac-config.yaml
│   └── exercises/
│
├── module-04-argocd-in-practice/
│   ├── README.md
│   ├── lecture-notes.md
│   ├── lab-guide.md
│   ├── examples/
│   │   ├── rollouts/
│   │   │   ├── rollout-canary.yaml
│   │   │   ├── rollout-bluegreen.yaml
│   │   │   └── analysis-template.yaml
│   │   ├── ci-integration/
│   │   │   ├── .github/
│   │   │   │   └── workflows/
│   │   │   │       └── deploy.yaml
│   │   │   └── gitlab-ci.yaml
│   │   └── notifications/
│   │       └── argocd-notifications-cm.yaml
│   └── exercises/
│
├── module-05-ansible-fundamentals/
│   ├── README.md
│   ├── lecture-notes.md
│   ├── lab-guide.md
│   ├── examples/
│   │   ├── inventory/
│   │   │   ├── hosts.ini
│   │   │   └── hosts.yaml
│   │   ├── playbooks/
│   │   │   ├── 01-ping.yaml
│   │   │   ├── 02-package-install.yaml
│   │   │   ├── 03-user-management.yaml
│   │   │   └── 04-service-config.yaml
│   │   └── variables/
│   │       ├── group_vars/
│   │       │   └── all.yaml
│   │       └── host_vars/
│   └── exercises/
│
├── module-06-ansible-roles/
│   ├── README.md
│   ├── lecture-notes.md
│   ├── lab-guide.md
│   ├── examples/
│   │   └── roles/
│   │       └── webserver/
│   │           ├── defaults/
│   │           │   └── main.yaml
│   │           ├── tasks/
│   │           │   └── main.yaml
│   │           ├── handlers/
│   │           │   └── main.yaml
│   │           ├── templates/
│   │           │   └── nginx.conf.j2
│   │           ├── files/
│   │           └── meta/
│   │               └── main.yaml
│   └── exercises/
│
├── module-07-infrastructure-automation/
│   ├── README.md
│   ├── lecture-notes.md
│   ├── lab-guide.md
│   ├── examples/
│   │   ├── server-provisioning.yaml
│   │   ├── app-deployment.yaml
│   │   └── security-hardening.yaml
│   └── exercises/
│
├── module-08-ansible-argocd-integration/
│   ├── README.md
│   ├── lecture-notes.md
│   ├── lab-guide.md
│   ├── examples/
│   │   ├── k8s-cluster-setup.yaml
│   │   ├── argocd-install.yaml
│   │   └── argocd-bootstrap.yaml
│   └── exercises/
│
├── final-project/
│   ├── README.md
│   ├── requirements.md
│   └── reference-implementation/
│
├── scripts/
│   ├── setup-environment.sh
│   ├── cleanup.sh
│   └── verify-prerequisites.sh
│
└── resources/
    ├── cheatsheets/
    │   ├── argocd-cli.md
    │   ├── kubectl.md
    │   └── ansible.md
    ├── troubleshooting.md
    └── additional-resources.md
```

## File Content Specifications

### Root README.md
Create a comprehensive README with:
- Workshop overview and learning objectives
- Target audience
- Prerequisites (Docker, kubectl, Git, basic K8s knowledge)
- Module breakdown with links
- Time commitment estimate (3-4 weeks, 5-10 hours/week)
- Getting started instructions
- Contributing guidelines
- License information

### .gitignore
Include patterns for:
- Python: `*.pyc`, `__pycache__/`, `*.pyo`, `venv/`, `.env`
- Ansible: `*.retry`, `.vault_pass`
- Kubernetes: `kubeconfig*`, `*.key`, `*.crt`
- IDE: `.vscode/`, `.idea/`, `*.swp`
- OS: `.DS_Store`, `Thumbs.db`
- Secrets: `secrets/`, `*.secret`, `*.pem`

### docs/00-prerequisites.md
Detail the required software and knowledge:
- Docker Desktop (or similar)
- kubectl (latest stable)
- kind or minikube
- Git
- GitHub account
- ArgoCD CLI
- Ansible
- Basic terminal/shell skills
- Basic Kubernetes concepts
- Basic YAML understanding

### docs/01-setup-guide.md
Step-by-step environment setup:
- Installing Docker
- Installing kubectl
- Installing kind
- Creating test cluster
- Verifying installation

### docs/workshop-outline.md
Complete workshop structure with:
- All 8 modules listed
- Learning objectives per module
- Estimated time per module
- Prerequisites for each module

---

## Module 1: GitOps & ArgoCD Introduction

### module-01-gitops-argocd-intro/README.md
Include:
- Module overview
- Learning objectives
- Prerequisites
- Estimated time: 2-3 hours
- Link to lecture notes
- Link to lab guide

### module-01-gitops-argocd-intro/lecture-notes.md
Content structure:
```markdown
# Module 1: GitOps Principles & ArgoCD Introduction

## Part 1: GitOps Philosophy
- Definition of GitOps
- Four principles of GitOps
- Traditional CD vs GitOps comparison
- Benefits of GitOps

## Part 2: ArgoCD Architecture
- Core components (API Server, Repo Server, Application Controller, Redis, Dex)
- How ArgoCD works
- Key concepts (Application, Project, Sync Status, Health Status)

## Part 3: ArgoCD Installation
- Installation methods
- Accessing the UI
- CLI installation

## Summary & Key Takeaways
```

### module-01-gitops-argocd-intro/lab-guide.md
Hands-on exercises:
```markdown
# Module 1: Lab Guide

## Lab 1: Setup Local Kubernetes Cluster
- Create kind cluster
- Verify cluster
- Explore cluster

## Lab 2: Install ArgoCD
- Create namespace
- Install ArgoCD
- Access UI
- Get admin password
- Install CLI

## Lab 3: Deploy First Application
- Create sample Git repo
- Create ArgoCD application
- Sync application
- Verify deployment
- Test GitOps workflow

## Challenge Exercise
- Deploy your own application
- Implement auto-sync
- Configure sync waves
```

### module-01-gitops-argocd-intro/setup/kind-cluster.yaml
```yaml
kind: Cluster
apiVersion: kind.x-k8s.io/v1alpha4
name: argocd-workshop
nodes:
- role: control-plane
  kubeadmConfigPatches:
  - |
    kind: InitConfiguration
    nodeRegistration:
      kubeletExtraArgs:
        node-labels: "ingress-ready=true"
  extraPortMappings:
  - containerPort: 80
    hostPort: 80
    protocol: TCP
  - containerPort: 443
    hostPort: 443
    protocol: TCP
```

### module-01-gitops-argocd-intro/setup/install-argocd.sh
```bash
#!/bin/bash
set -e

echo "Installing ArgoCD..."

# Create namespace
kubectl create namespace argocd

# Install ArgoCD
kubectl apply -n argocd -f https://raw.githubusercontent.com/argoproj/argo-cd/stable/manifests/install.yaml

# Wait for pods to be ready
echo "Waiting for ArgoCD pods to be ready..."
kubectl wait --for=condition=Ready pods --all -n argocd --timeout=300s

# Get admin password
echo ""
echo "ArgoCD installed successfully!"
echo "Admin password:"
kubectl -n argocd get secret argocd-initial-admin-secret -o jsonpath="{.data.password}" | base64 -d
echo ""
echo ""
echo "Access ArgoCD UI with: kubectl port-forward svc/argocd-server -n argocd 8080:443"
echo "Then open: https://localhost:8080"
```

### module-01-gitops-argocd-intro/examples/nginx-app/deployment.yaml
```yaml
apiVersion: apps/v1
kind: Deployment
metadata:
  name: nginx-deployment
  labels:
    app: nginx
spec:
  replicas: 2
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
        image: nginx:1.25
        ports:
        - containerPort: 80
        resources:
          requests:
            memory: "64Mi"
            cpu: "100m"
          limits:
            memory: "128Mi"
            cpu: "200m"
```

### module-01-gitops-argocd-intro/examples/nginx-app/service.yaml
```yaml
apiVersion: v1
kind: Service
metadata:
  name: nginx-service
  labels:
    app: nginx
spec:
  type: ClusterIP
  selector:
    app: nginx
  ports:
  - protocol: TCP
    port: 80
    targetPort: 80
```

### module-01-gitops-argocd-intro/examples/nginx-app/argocd-application.yaml
```yaml
apiVersion: argoproj.io/v1alpha1
kind: Application
metadata:
  name: nginx-app
  namespace: argocd
spec:
  project: default
  source:
    repoURL: https://github.com/YOUR_USERNAME/argocd-ansible-workshop
    targetRevision: HEAD
    path: module-01-gitops-argocd-intro/examples/nginx-app
  destination:
    server: https://kubernetes.default.svc
    namespace: default
  syncPolicy:
    automated:
      prune: true
      selfHeal: true
    syncOptions:
    - CreateNamespace=true
```

### module-01-gitops-argocd-intro/solutions/exercise-01-solution.md
```markdown
# Exercise 1 Solution: Deploy Your First Application

## Step 1: Create Application Manifests
[Detailed solution steps...]

## Step 2: Create ArgoCD Application
[CLI and UI methods...]

## Step 3: Verify Deployment
[Verification commands...]

## Common Issues and Troubleshooting
[Common problems and solutions...]
```

---

## Module 2: Deployment Patterns

### module-02-deployment-patterns/examples/helm-app/Chart.yaml
```yaml
apiVersion: v2
name: demo-app
description: A demonstration Helm chart for the workshop
type: application
version: 0.1.0
appVersion: "1.0"
```

### module-02-deployment-patterns/examples/helm-app/values.yaml
```yaml
replicaCount: 2

image:
  repository: nginx
  pullPolicy: IfNotPresent
  tag: "1.25"

service:
  type: ClusterIP
  port: 80

resources:
  limits:
    cpu: 200m
    memory: 128Mi
  requests:
    cpu: 100m
    memory: 64Mi

autoscaling:
  enabled: false
  minReplicas: 2
  maxReplicas: 5
  targetCPUUtilizationPercentage: 80
```

### module-02-deployment-patterns/examples/kustomize-app/base/kustomization.yaml
```yaml
apiVersion: kustomize.config.k8s.io/v1beta1
kind: Kustomization

resources:
  - deployment.yaml
  - service.yaml

commonLabels:
  app: demo-kustomize
```

### module-02-deployment-patterns/examples/kustomize-app/overlays/dev/kustomization.yaml
```yaml
apiVersion: kustomize.config.k8s.io/v1beta1
kind: Kustomization

namespace: dev

bases:
  - ../../base

commonLabels:
  environment: dev

replicas:
  - name: demo-deployment
    count: 1
```

---

## Scripts

### scripts/setup-environment.sh
```bash
#!/bin/bash
set -e

echo "==================================="
echo "Workshop Environment Setup"
echo "==================================="

# Check prerequisites
echo "Checking prerequisites..."

command -v docker >/dev/null 2>&1 || { echo "Docker is required but not installed. Aborting." >&2; exit 1; }
command -v kubectl >/dev/null 2>&1 || { echo "kubectl is required but not installed. Aborting." >&2; exit 1; }
command -v kind >/dev/null 2>&1 || { echo "kind is required but not installed. Aborting." >&2; exit 1; }

echo "✓ All prerequisites installed"

# Create kind cluster
echo ""
echo "Creating kind cluster..."
kind create cluster --config module-01-gitops-argocd-intro/setup/kind-cluster.yaml

# Install ArgoCD
echo ""
echo "Installing ArgoCD..."
bash module-01-gitops-argocd-intro/setup/install-argocd.sh

echo ""
echo "==================================="
echo "Setup Complete!"
echo "==================================="
```

### scripts/cleanup.sh
```bash
#!/bin/bash
set -e

echo "Cleaning up workshop environment..."

# Delete kind cluster
kind delete cluster --name argocd-workshop

echo "Cleanup complete!"
```

### scripts/verify-prerequisites.sh
```bash
#!/bin/bash

echo "Verifying prerequisites..."
echo ""

# Check Docker
if command -v docker >/dev/null 2>&1; then
    echo "✓ Docker installed: $(docker --version)"
else
    echo "✗ Docker not found"
fi

# Check kubectl
if command -v kubectl >/dev/null 2>&1; then
    echo "✓ kubectl installed: $(kubectl version --client --short 2>/dev/null || kubectl version --client)"
else
    echo "✗ kubectl not found"
fi

# Check kind
if command -v kind >/dev/null 2>&1; then
    echo "✓ kind installed: $(kind version)"
else
    echo "✗ kind not found"
fi

# Check Git
if command -v git >/dev/null 2>&1; then
    echo "✓ Git installed: $(git --version)"
else
    echo "✗ Git not found"
fi

echo ""
echo "Verification complete!"
```

---

## Resources

### resources/cheatsheets/argocd-cli.md
```markdown
# ArgoCD CLI Cheat Sheet

## Application Management
- `argocd app list` - List all applications
- `argocd app get <app-name>` - Get application details
- `argocd app create <app-name>` - Create application
- `argocd app delete <app-name>` - Delete application
- `argocd app sync <app-name>` - Sync application
- `argocd app diff <app-name>` - Show differences between Git and cluster

## Sync Operations
- `argocd app sync <app-name> --prune` - Sync and prune resources
- `argocd app sync <app-name> --dry-run` - Preview sync
- `argocd app wait <app-name>` - Wait for sync to complete

## Project Management
- `argocd proj list` - List projects
- `argocd proj create <proj-name>` - Create project

## Login
- `argocd login <server> --username admin --password <pwd>`
```

### resources/cheatsheets/kubectl.md
```markdown
# kubectl Cheat Sheet

## Basic Commands
- `kubectl get pods` - List pods
- `kubectl get deployments` - List deployments
- `kubectl get services` - List services
- `kubectl describe pod <pod-name>` - Describe pod

## Namespaces
- `kubectl get namespaces` - List namespaces
- `kubectl get pods -n <namespace>` - List pods in namespace
- `kubectl config set-context --current --namespace=<namespace>` - Set default namespace

## Logs and Debugging
- `kubectl logs <pod-name>` - View pod logs
- `kubectl logs -f <pod-name>` - Follow logs
- `kubectl exec -it <pod-name> -- /bin/bash` - Execute command in pod
```

### resources/troubleshooting.md
```markdown
# Troubleshooting Guide

## ArgoCD Issues

### Application Stuck in Progressing State
**Symptoms:** Application shows "Progressing" but never reaches "Healthy"

**Solutions:**
1. Check pod status: `kubectl get pods -n <namespace>`
2. View pod logs: `kubectl logs <pod-name> -n <namespace>`
3. Check events: `kubectl get events -n <namespace>`

### Application Out of Sync
**Symptoms:** Application constantly shows "OutOfSync"

**Solutions:**
1. Check for manual changes in cluster
2. Verify Git repository is accessible
3. Review sync policy configuration

## Kubernetes Issues

### Pods in CrashLoopBackOff
**Solutions:**
1. Check logs: `kubectl logs <pod-name>`
2. Verify image exists and is accessible
3. Check resource limits
4. Verify configuration and secrets

### ImagePullBackOff
**Solutions:**
1. Verify image name and tag
2. Check image registry credentials
3. Ensure registry is accessible
```

---

## Instructions for Claude Code

1. **Create the complete directory structure** as outlined above
2. **Generate all specified files** with the content provided
3. **Make all shell scripts executable**: chmod +x on all .sh files
4. **Ensure consistent formatting**:
   - Use 2-space indentation for YAML
   - Use 4-space indentation for shell scripts
   - Use proper markdown formatting
5. **Add TODO comments** in files that need customization (like repository URLs)
6. **Create placeholder content** for Module 3-8 files with basic structure but note "Content to be added in future modules"
7. **Initialize git repository** if possible

## Additional Notes

- All examples should be functional and tested
- Include helpful comments in code files
- Use consistent naming conventions
- Add validation in shell scripts
- Include error handling where appropriate

## Priority Order

1. Root files (README, .gitignore, LICENSE)
2. docs/ directory
3. Module 1 complete with all files
4. scripts/ directory
5. resources/ directory
6. Module 2-8 skeleton structure with placeholder README files

This specification provides everything Claude Code needs to scaffold the entire project!