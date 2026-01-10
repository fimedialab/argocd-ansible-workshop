#!/bin/bash
# Prerequisites Verification Script
# Checks if all required tools are installed and properly configured

echo "=========================================="
echo "Verifying Workshop Prerequisites"
echo "=========================================="
echo ""

# Initialize counters
REQUIRED_COUNT=0
OPTIONAL_COUNT=0
MISSING_REQUIRED=0
MISSING_OPTIONAL=0

# Color codes (optional - will work in most terminals)
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
NC='\033[0m' # No Color

# Helper function to check command
check_command() {
    local cmd=$1
    local name=$2
    local required=$3
    local get_version=$4

    if command -v "$cmd" >/dev/null 2>&1; then
        version=$(eval "$get_version" 2>/dev/null || echo "unknown")
        echo -e "${GREEN}✓${NC} $name installed: $version"
        if [ "$required" = "required" ]; then
            ((REQUIRED_COUNT++))
        else
            ((OPTIONAL_COUNT++))
        fi
        return 0
    else
        echo -e "${RED}✗${NC} $name not found"
        if [ "$required" = "required" ]; then
            ((MISSING_REQUIRED++))
        else
            ((MISSING_OPTIONAL++))
        fi
        return 1
    fi
}

# Check required tools
echo "Required Tools:"
echo "---------------"

check_command "docker" "Docker" "required" "docker --version"
check_command "kubectl" "kubectl" "required" "kubectl version --client --short 2>/dev/null || kubectl version --client | head -n 1"
check_command "kind" "kind" "required" "kind version"
check_command "git" "Git" "required" "git --version"

echo ""

# Check Docker daemon
if command -v docker >/dev/null 2>&1; then
    if docker ps >/dev/null 2>&1; then
        echo -e "${GREEN}✓${NC} Docker daemon is running"
    else
        echo -e "${RED}✗${NC} Docker daemon is not running"
        ((MISSING_REQUIRED++))
    fi
fi

echo ""

# Check optional tools
echo "Optional Tools:"
echo "---------------"

check_command "argocd" "ArgoCD CLI" "optional" "argocd version --client 2>/dev/null | head -n 1"
check_command "helm" "Helm" "optional" "helm version --short"
check_command "ansible" "Ansible" "optional" "ansible --version | head -n 1"
check_command "kustomize" "Kustomize" "optional" "kustomize version"

echo ""

# Check Git configuration
echo "Git Configuration:"
echo "------------------"

if command -v git >/dev/null 2>&1; then
    GIT_USER=$(git config --global user.name 2>/dev/null || echo "not set")
    GIT_EMAIL=$(git config --global user.email 2>/dev/null || echo "not set")

    if [ "$GIT_USER" != "not set" ] && [ "$GIT_EMAIL" != "not set" ]; then
        echo -e "${GREEN}✓${NC} Git user name: $GIT_USER"
        echo -e "${GREEN}✓${NC} Git user email: $GIT_EMAIL"
    else
        echo -e "${YELLOW}⚠${NC}  Git not fully configured"
        echo "  Run: git config --global user.name \"Your Name\""
        echo "  Run: git config --global user.email \"your@email.com\""
    fi
fi

echo ""

# Check system resources
echo "System Resources:"
echo "-----------------"

# Check available disk space
if command -v df >/dev/null 2>&1; then
    DISK_AVAIL=$(df -h . | awk 'NR==2 {print $4}')
    echo "Available disk space: $DISK_AVAIL"
fi

# Check available memory (Linux)
if [ -f /proc/meminfo ]; then
    MEM_TOTAL=$(grep MemTotal /proc/meminfo | awk '{printf "%.1f GB", $2/1024/1024}')
    MEM_AVAIL=$(grep MemAvailable /proc/meminfo | awk '{printf "%.1f GB", $2/1024/1024}')
    echo "Total memory: $MEM_TOTAL"
    echo "Available memory: $MEM_AVAIL"
fi

# Check available memory (macOS)
if command -v sysctl >/dev/null 2>&1 && sysctl hw.memsize >/dev/null 2>&1; then
    MEM_TOTAL=$(sysctl -n hw.memsize | awk '{printf "%.1f GB", $1/1024/1024/1024}')
    echo "Total memory: $MEM_TOTAL"
fi

echo ""

# Check if kubectl can connect to a cluster
echo "Kubernetes Cluster:"
echo "-------------------"

if command -v kubectl >/dev/null 2>&1; then
    if kubectl cluster-info >/dev/null 2>&1; then
        CLUSTER_CONTEXT=$(kubectl config current-context)
        echo -e "${GREEN}✓${NC} Connected to cluster: $CLUSTER_CONTEXT"

        # Check if it's the workshop cluster
        if [[ "$CLUSTER_CONTEXT" == "kind-argocd-workshop" ]]; then
            echo -e "${GREEN}✓${NC} Workshop cluster detected"
        fi
    else
        echo -e "${YELLOW}⚠${NC}  No Kubernetes cluster detected (this is OK if you haven't set up yet)"
    fi
else
    echo "kubectl not available - skipping cluster check"
fi

echo ""

# Summary
echo "=========================================="
echo "Summary"
echo "=========================================="
echo ""

if [ $MISSING_REQUIRED -eq 0 ]; then
    echo -e "${GREEN}✓ All required tools are installed!${NC}"
else
    echo -e "${RED}✗ Missing $MISSING_REQUIRED required tool(s)${NC}"
    echo ""
    echo "Please install missing tools before proceeding."
    echo "See docs/00-prerequisites.md for installation instructions."
fi

if [ $MISSING_OPTIONAL -gt 0 ]; then
    echo -e "${YELLOW}⚠ $MISSING_OPTIONAL optional tool(s) not installed${NC}"
    echo "  (These can be installed later as needed)"
fi

echo ""

# Next steps
if [ $MISSING_REQUIRED -eq 0 ]; then
    echo "Next Steps:"
    echo "-----------"

    if kubectl cluster-info >/dev/null 2>&1 && [[ "$(kubectl config current-context)" == "kind-argocd-workshop" ]]; then
        echo "1. Your workshop environment is ready!"
        echo "2. Start with Module 1:"
        echo "   cd module-01-gitops-argocd-intro"
        echo "   cat README.md"
    else
        echo "1. Set up the workshop environment:"
        echo "   ./scripts/setup-environment.sh"
        echo ""
        echo "2. Or manually create kind cluster:"
        echo "   kind create cluster --config module-01-gitops-argocd-intro/setup/kind-cluster.yaml"
    fi

    echo ""
    echo "For detailed setup instructions, see:"
    echo "  docs/01-setup-guide.md"
else
    echo "Install missing prerequisites and run this script again."
fi

echo ""
echo "=========================================="

# Exit with error code if required tools are missing
exit $MISSING_REQUIRED
