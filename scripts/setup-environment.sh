#!/bin/bash
# Workshop Environment Setup Script
# This script sets up the complete workshop environment including kind cluster and ArgoCD

set -e

echo "==================================="
echo "Workshop Environment Setup"
echo "==================================="
echo ""

# Change to repository root
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
REPO_ROOT="$(dirname "$SCRIPT_DIR")"
cd "$REPO_ROOT"

echo "Repository: $REPO_ROOT"
echo ""

# Check prerequisites
echo "Checking prerequisites..."
echo ""

MISSING_TOOLS=()

if ! command -v docker >/dev/null 2>&1; then
    echo "✗ Docker is not installed"
    MISSING_TOOLS+=("docker")
else
    echo "✓ Docker is installed: $(docker --version)"
fi

if ! command -v kubectl >/dev/null 2>&1; then
    echo "✗ kubectl is not installed"
    MISSING_TOOLS+=("kubectl")
else
    echo "✓ kubectl is installed: $(kubectl version --client --short 2>/dev/null || kubectl version --client)"
fi

if ! command -v kind >/dev/null 2>&1; then
    echo "✗ kind is not installed"
    MISSING_TOOLS+=("kind")
else
    echo "✓ kind is installed: $(kind version)"
fi

if ! command -v git >/dev/null 2>&1; then
    echo "✗ Git is not installed"
    MISSING_TOOLS+=("git")
else
    echo "✓ Git is installed: $(git --version)"
fi

echo ""

# Exit if prerequisites are missing
if [ ${#MISSING_TOOLS[@]} -ne 0 ]; then
    echo "Error: Missing required tools: ${MISSING_TOOLS[*]}"
    echo "Please install the missing tools and try again."
    echo "See docs/00-prerequisites.md for installation instructions."
    exit 1
fi

echo "✓ All prerequisites are installed"
echo ""

# Check if Docker is running
if ! docker ps >/dev/null 2>&1; then
    echo "Error: Docker is not running"
    echo "Please start Docker and try again."
    exit 1
fi

echo "✓ Docker daemon is running"
echo ""

# Create kind cluster
echo "==================================="
echo "Creating kind cluster..."
echo "==================================="
echo ""

# Check if cluster already exists
if kind get clusters 2>/dev/null | grep -q "^argocd-workshop$"; then
    echo "⚠ Cluster 'argocd-workshop' already exists"
    read -p "Do you want to delete it and create a new one? (y/N): " -n 1 -r
    echo
    if [[ $REPLY =~ ^[Yy]$ ]]; then
        echo "Deleting existing cluster..."
        kind delete cluster --name argocd-workshop
    else
        echo "Using existing cluster"
        kubectl cluster-info --context kind-argocd-workshop
    fi
fi

# Create cluster if it doesn't exist
if ! kind get clusters 2>/dev/null | grep -q "^argocd-workshop$"; then
    echo "Creating new kind cluster (this may take a minute)..."
    kind create cluster --config module-01-gitops-argocd-intro/setup/kind-cluster.yaml
    echo "✓ Cluster created successfully"
else
    echo "✓ Cluster is ready"
fi

echo ""

# Verify cluster
echo "Verifying cluster access..."
kubectl cluster-info
echo ""
kubectl get nodes
echo ""

# Install ArgoCD
echo "==================================="
echo "Installing ArgoCD..."
echo "==================================="
echo ""

bash module-01-gitops-argocd-intro/setup/install-argocd.sh

echo ""
echo "==================================="
echo "Setup Complete!"
echo "==================================="
echo ""
echo "Next Steps:"
echo ""
echo "1. Access ArgoCD UI:"
echo "   kubectl port-forward svc/argocd-server -n argocd 8080:443"
echo "   Then open: https://localhost:8080"
echo ""
echo "2. Start Module 1:"
echo "   cd module-01-gitops-argocd-intro"
echo "   cat README.md"
echo ""
echo "3. For help, see:"
echo "   docs/01-setup-guide.md"
echo ""
echo "==================================="
