# Module 2: Deployment Patterns with ArgoCD

## Module Overview

This module explores different deployment patterns and configuration management tools that work with ArgoCD. You'll learn when and how to use raw YAML, Helm charts, and Kustomize for your Kubernetes applications.

## Learning Objectives

By the end of this module, you will be able to:

- ✅ Deploy applications using raw YAML manifests
- ✅ Create and deploy Helm charts with ArgoCD
- ✅ Use Kustomize for environment-specific configurations
- ✅ Compare and contrast different deployment patterns
- ✅ Choose the right pattern for your use case
- ✅ Manage multi-environment deployments

## Prerequisites

- Completed Module 1
- Understanding of basic Kubernetes resources
- Familiarity with YAML syntax
- ArgoCD environment set up and running

## Estimated Time

**Total:** 3-4 hours
- Lecture/Reading: 60 minutes
- Hands-on Labs: 90-120 minutes
- Exercises: 30-45 minutes

## Module Structure

### 📖 Lecture Notes
**Content:** Deployment patterns overview, comparison, and best practices
- Raw YAML deployments
- Helm charts and templating
- Kustomize overlays and patches
- When to use each pattern

### 🔬 Lab Guide
**Hands-on exercises:**
- Lab 1: Deploy with raw YAML
- Lab 2: Create and deploy Helm chart
- Lab 3: Use Kustomize for multi-environment
- Lab 4: Compare all three approaches

### 📂 Examples
- `examples/raw-yaml/` - Basic YAML deployments
- `examples/helm-app/` - Helm chart with multiple value files
- `examples/kustomize-app/` - Kustomize base and overlays

### 💡 Exercises
- Exercise 1: Convert raw YAML to Helm
- Exercise 2: Create Kustomize overlays for different environments

## Key Concepts

### Raw YAML
- Simple, direct deployment
- No templating or abstraction
- Good for simple apps or learning
- Version control friendly

### Helm
- Package manager for Kubernetes
- Template-based configuration
- Reusable charts
- Dependency management
- Good for complex applications

### Kustomize
- Configuration management without templates
- Overlay-based customization
- Native kubectl integration
- Patch and transformation system
- Good for environment variations

## Getting Started

1. Ensure your ArgoCD environment from Module 1 is running
2. Read the lecture notes (coming soon)
3. Follow the lab guide (coming soon)
4. Complete the exercises

## What's Next?

**[Module 3: Advanced ArgoCD Patterns](../module-03-advanced-patterns/README.md)**
- App of Apps pattern
- ApplicationSets
- RBAC and Projects

---

**Note:** This module is under development. Complete content including lecture notes, lab guide, and detailed examples will be added soon. In the meantime, explore the examples directory and refer to Module 1 for fundamental ArgoCD concepts.

## Quick Start

```bash
cd module-02-deployment-patterns/examples

# Try the examples:
# 1. Raw YAML deployment
kubectl apply -f raw-yaml/

# 2. Helm deployment
helm install my-app helm-app/

# 3. Kustomize deployment
kubectl apply -k kustomize-app/overlays/dev/
```
