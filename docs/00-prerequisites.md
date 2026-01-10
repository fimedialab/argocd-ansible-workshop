# Prerequisites

This document outlines all the required and optional tools needed to complete the ArgoCD & Ansible Workshop.

## Required Software

### 1. Docker Desktop (or Docker Engine)

Docker is required to run containerized applications and Kubernetes clusters locally.

**Installation:**
- **macOS/Windows**: Download [Docker Desktop](https://www.docker.com/products/docker-desktop)
- **Linux**: Install Docker Engine
  ```bash
  # Ubuntu/Debian
  curl -fsSL https://get.docker.com -o get-docker.sh
  sudo sh get-docker.sh

  # Add your user to docker group (logout/login required)
  sudo usermod -aG docker $USER
  ```

**Verify Installation:**
```bash
docker --version
docker ps
```

### 2. kubectl

kubectl is the Kubernetes command-line tool for interacting with Kubernetes clusters.

**Installation:**
- **macOS**:
  ```bash
  brew install kubectl
  ```
- **Linux**:
  ```bash
  curl -LO "https://dl.k8s.io/release/$(curl -L -s https://dl.k8s.io/release/stable.txt)/bin/linux/amd64/kubectl"
  sudo install -o root -g root -m 0755 kubectl /usr/local/bin/kubectl
  ```
- **Windows**:
  ```powershell
  choco install kubernetes-cli
  ```

**Verify Installation:**
```bash
kubectl version --client
```

### 3. kind (Kubernetes in Docker)

kind is a tool for running local Kubernetes clusters using Docker containers.

**Installation:**
- **macOS**:
  ```bash
  brew install kind
  ```
- **Linux**:
  ```bash
  curl -Lo ./kind https://kind.sigs.k8s.io/dl/v0.20.0/kind-linux-amd64
  chmod +x ./kind
  sudo mv ./kind /usr/local/bin/kind
  ```
- **Windows**:
  ```powershell
  choco install kind
  ```

**Verify Installation:**
```bash
kind version
```

**Alternative: minikube**

If you prefer minikube over kind:
```bash
# macOS
brew install minikube

# Linux
curl -LO https://storage.googleapis.com/minikube/releases/latest/minikube-linux-amd64
sudo install minikube-linux-amd64 /usr/local/bin/minikube

# Windows
choco install minikube
```

### 4. Git

Git is required for version control and GitOps workflows.

**Installation:**
- **macOS**:
  ```bash
  brew install git
  ```
- **Linux**:
  ```bash
  sudo apt-get install git  # Ubuntu/Debian
  sudo yum install git      # RHEL/CentOS
  ```
- **Windows**: Download from [git-scm.com](https://git-scm.com/)

**Verify Installation:**
```bash
git --version
```

**Configuration:**
```bash
git config --global user.name "Your Name"
git config --global user.email "your.email@example.com"
```

### 5. GitHub Account

A GitHub account is needed to host your workshop repositories and practice GitOps workflows.

**Sign up:** [github.com/join](https://github.com/join)

**SSH Key Setup (Recommended):**
```bash
# Generate SSH key
ssh-keygen -t ed25519 -C "your.email@example.com"

# Copy public key
cat ~/.ssh/id_ed25519.pub

# Add to GitHub: Settings → SSH and GPG keys → New SSH key
```

## Optional but Recommended

### 6. ArgoCD CLI

The ArgoCD CLI is useful for managing applications from the command line.

**Installation:**
- **macOS**:
  ```bash
  brew install argocd
  ```
- **Linux**:
  ```bash
  curl -sSL -o argocd-linux-amd64 https://github.com/argoproj/argo-cd/releases/latest/download/argocd-linux-amd64
  sudo install -m 555 argocd-linux-amd64 /usr/local/bin/argocd
  rm argocd-linux-amd64
  ```
- **Windows**:
  ```powershell
  # Download from https://github.com/argoproj/argo-cd/releases/latest
  ```

**Verify Installation:**
```bash
argocd version --client
```

### 7. Ansible

Ansible is covered in modules 5-8. You can install it before starting or when you reach those modules.

**Installation:**
- **macOS**:
  ```bash
  brew install ansible
  ```
- **Linux**:
  ```bash
  sudo apt-get install ansible      # Ubuntu/Debian
  sudo yum install ansible          # RHEL/CentOS
  # Or via pip
  pip install ansible
  ```
- **Windows**: Use WSL2 (Windows Subsystem for Linux) and install as on Linux

**Verify Installation:**
```bash
ansible --version
```

### 8. Helm

Helm is covered in Module 2 but is useful to have installed early.

**Installation:**
- **macOS**:
  ```bash
  brew install helm
  ```
- **Linux**:
  ```bash
  curl https://raw.githubusercontent.com/helm/helm/main/scripts/get-helm-3 | bash
  ```
- **Windows**:
  ```powershell
  choco install kubernetes-helm
  ```

**Verify Installation:**
```bash
helm version
```

## Required Knowledge

### Terminal/Command Line Skills
- Navigating directories (`cd`, `ls`, `pwd`)
- Creating/editing files
- Running scripts
- Understanding file paths

### Basic Kubernetes Concepts
- **Pods**: Smallest deployable units
- **Deployments**: Managing replica sets
- **Services**: Exposing applications
- **Namespaces**: Logical cluster separation
- **ConfigMaps/Secrets**: Configuration management

**Recommended Learning:**
- [Kubernetes Basics Tutorial](https://kubernetes.io/docs/tutorials/kubernetes-basics/)
- [kubectl Cheat Sheet](https://kubernetes.io/docs/reference/kubectl/cheatsheet/)

### YAML Syntax
- Key-value pairs
- Lists and arrays
- Indentation (2 or 4 spaces)
- Comments

**Quick Example:**
```yaml
# This is a comment
name: my-app
replicas: 3
labels:
  app: nginx
  env: production
ports:
  - 80
  - 443
```

### Git Basics
- Cloning repositories (`git clone`)
- Making commits (`git add`, `git commit`)
- Pushing changes (`git push`)
- Creating branches (`git checkout -b`)
- Basic understanding of Git workflow

## System Requirements

### Minimum Hardware
- **CPU**: 2 cores
- **RAM**: 8 GB (4 GB for OS, 4 GB for Docker/Kubernetes)
- **Disk**: 20 GB free space

### Recommended Hardware
- **CPU**: 4+ cores
- **RAM**: 16 GB
- **Disk**: 40 GB free space
- **SSD**: For better performance

## Verification Script

Run the provided verification script to check your setup:

```bash
./scripts/verify-prerequisites.sh
```

This script checks for:
- Docker installation and daemon status
- kubectl availability
- kind/minikube installation
- Git configuration
- Available disk space
- Docker resource allocation

## Troubleshooting

### Docker Not Running
```bash
# macOS/Windows: Start Docker Desktop application
# Linux:
sudo systemctl start docker
sudo systemctl enable docker
```

### kubectl Connection Issues
```bash
# Check if kubectl can connect to cluster
kubectl cluster-info

# If no cluster, create one with kind
kind create cluster
```

### Permission Denied Errors (Linux)
```bash
# Add user to docker group
sudo usermod -aG docker $USER
# Logout and login again
```

## Next Steps

Once all prerequisites are installed:
1. Run `./scripts/verify-prerequisites.sh` to confirm setup
2. Proceed to [Setup Guide](01-setup-guide.md)
3. Start [Module 1](../module-01-gitops-argocd-intro/README.md)

## Additional Resources

- [Docker Documentation](https://docs.docker.com/)
- [Kubernetes Documentation](https://kubernetes.io/docs/)
- [kind Documentation](https://kind.sigs.k8s.io/)
- [ArgoCD Documentation](https://argo-cd.readthedocs.io/)
- [Ansible Documentation](https://docs.ansible.com/)
