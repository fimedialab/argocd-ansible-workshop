#!/bin/bash
# Workshop Environment Cleanup Script
# This script removes all workshop resources including the kind cluster

set -e

echo "==================================="
echo "Workshop Environment Cleanup"
echo "==================================="
echo ""

# Warning message
echo "⚠  WARNING ⚠"
echo "This will delete:"
echo "  - Kind cluster 'argocd-workshop'"
echo "  - All ArgoCD applications and data"
echo "  - All deployed resources"
echo ""

# Confirm deletion
read -p "Are you sure you want to continue? (y/N): " -n 1 -r
echo
if [[ ! $REPLY =~ ^[Yy]$ ]]; then
    echo "Cleanup cancelled"
    exit 0
fi

echo ""
echo "Starting cleanup..."
echo ""

# Check if kind is installed
if ! command -v kind >/dev/null 2>&1; then
    echo "Error: kind is not installed"
    exit 1
fi

# Check if cluster exists
if kind get clusters 2>/dev/null | grep -q "^argocd-workshop$"; then
    echo "Deleting kind cluster 'argocd-workshop'..."
    kind delete cluster --name argocd-workshop
    echo "✓ Cluster deleted successfully"
else
    echo "⚠ Cluster 'argocd-workshop' not found (already deleted?)"
fi

echo ""

# Verify deletion
if kind get clusters 2>/dev/null | grep -q "^argocd-workshop$"; then
    echo "✗ Error: Cluster still exists"
    exit 1
else
    echo "✓ Cluster successfully removed"
fi

echo ""
echo "==================================="
echo "Cleanup Complete!"
echo "==================================="
echo ""
echo "To recreate the environment, run:"
echo "  ./scripts/setup-environment.sh"
echo ""
