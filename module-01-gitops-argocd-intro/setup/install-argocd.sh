#!/bin/bash
# ArgoCD Installation Script
# This script installs ArgoCD in a Kubernetes cluster and displays access information

set -e

echo "=========================================="
echo "ArgoCD Installation Script"
echo "=========================================="
echo ""

# Check if kubectl is available
if ! command -v kubectl &> /dev/null; then
    echo "Error: kubectl is not installed or not in PATH"
    exit 1
fi

# Check if cluster is accessible
if ! kubectl cluster-info &> /dev/null; then
    echo "Error: Cannot connect to Kubernetes cluster"
    echo "Please ensure your cluster is running and kubectl is configured"
    exit 1
fi

echo "✓ Kubernetes cluster is accessible"
echo ""

# Create ArgoCD namespace
echo "Creating ArgoCD namespace..."
kubectl create namespace argocd --dry-run=client -o yaml | kubectl apply -f -
echo "✓ Namespace created"
echo ""

# Install ArgoCD
echo "Installing ArgoCD (this may take a minute)..."
kubectl apply -n argocd -f https://raw.githubusercontent.com/argoproj/argo-cd/stable/manifests/install.yaml
echo "✓ ArgoCD manifests applied"
echo ""

# Wait for ArgoCD pods to be ready
echo "Waiting for ArgoCD pods to be ready..."
echo "(This usually takes 2-3 minutes)"
kubectl wait --for=condition=Ready pods --all -n argocd --timeout=300s
echo "✓ All ArgoCD pods are ready"
echo ""

# Get admin password
echo "=========================================="
echo "ArgoCD Installation Complete!"
echo "=========================================="
echo ""
echo "ArgoCD Admin Credentials:"
echo "  Username: admin"
echo "  Password: $(kubectl -n argocd get secret argocd-initial-admin-secret -o jsonpath="{.data.password}" | base64 -d)"
echo ""
echo "To access ArgoCD UI:"
echo "  1. Run: kubectl port-forward svc/argocd-server -n argocd 8080:443"
echo "  2. Open: https://localhost:8080"
echo "  3. Accept the self-signed certificate warning"
echo "  4. Login with the credentials above"
echo ""
echo "To install ArgoCD CLI:"
echo "  macOS: brew install argocd"
echo "  Linux: curl -sSL -o argocd-linux-amd64 https://github.com/argoproj/argo-cd/releases/latest/download/argocd-linux-amd64 && sudo install -m 555 argocd-linux-amd64 /usr/local/bin/argocd"
echo ""
echo "To login via CLI:"
echo "  argocd login localhost:8080 --insecure"
echo ""
echo "=========================================="
