# Workshop Environment Setup Guide

This guide will walk you through setting up your local environment for the ArgoCD & Ansible Workshop.

## Overview

By the end of this guide, you will have:
- A local Kubernetes cluster running via kind
- ArgoCD installed and accessible
- All necessary tools configured
- A test application deployed

**Estimated Time:** 20-30 minutes

## Prerequisites Check

Before starting, verify all prerequisites are installed:

```bash
./scripts/verify-prerequisites.sh
```

If any tools are missing, refer to [Prerequisites](00-prerequisites.md).

## Step 1: Fork and Clone the Repository

### 1.1 Fork the Repository

1. Go to the workshop repository on GitHub
2. Click the "Fork" button in the top-right corner
3. Select your account as the destination

### 1.2 Clone Your Fork

```bash
git clone https://github.com/YOUR_USERNAME/argocd-ansible-workshop.git
cd argocd-ansible-workshop
```

**Important:** Replace `YOUR_USERNAME` with your GitHub username.

## Step 2: Create Kubernetes Cluster with kind

### 2.1 Review Cluster Configuration

View the kind cluster configuration:

```bash
cat module-01-gitops-argocd-intro/setup/kind-cluster.yaml
```

This configuration creates a cluster with:
- Single control-plane node
- Port mappings for HTTP/HTTPS (80/443)
- Labels for ingress

### 2.2 Create the Cluster

```bash
kind create cluster --config module-01-gitops-argocd-intro/setup/kind-cluster.yaml
```

**Expected Output:**
```
Creating cluster "argocd-workshop" ...
 ✓ Ensuring node image (kindest/node:v1.27.3) 🖼
 ✓ Preparing nodes 📦
 ✓ Writing configuration 📜
 ✓ Starting control-plane 🕹️
 ✓ Installing CNI 🔌
 ✓ Installing StorageClass 💾
Set kubectl context to "kind-argocd-workshop"
```

### 2.3 Verify Cluster

```bash
kubectl cluster-info
kubectl get nodes
```

**Expected Output:**
```
NAME                            STATUS   ROLES           AGE   VERSION
argocd-workshop-control-plane   Ready    control-plane   1m    v1.27.3
```

## Step 3: Install ArgoCD

### 3.1 Create ArgoCD Namespace

```bash
kubectl create namespace argocd
```

### 3.2 Install ArgoCD

```bash
kubectl apply -n argocd -f https://raw.githubusercontent.com/argoproj/argo-cd/stable/manifests/install.yaml
```

This installs:
- ArgoCD API Server
- Repository Server
- Application Controller
- Redis
- Dex (for SSO)

### 3.3 Wait for Pods to be Ready

```bash
kubectl wait --for=condition=Ready pods --all -n argocd --timeout=300s
```

**Alternatively**, watch pods until all are running:
```bash
kubectl get pods -n argocd -w
```

Press `Ctrl+C` when all pods show `Running` status.

### 3.4 Verify Installation

```bash
kubectl get all -n argocd
```

You should see:
- Multiple pods (all in `Running` state)
- Services (including `argocd-server`)
- Deployments and ReplicaSets

## Step 4: Access ArgoCD UI

### 4.1 Get Admin Password

```bash
kubectl -n argocd get secret argocd-initial-admin-secret -o jsonpath="{.data.password}" | base64 -d && echo
```

**Save this password** - you'll need it to log in.

### 4.2 Port Forward to ArgoCD Server

```bash
kubectl port-forward svc/argocd-server -n argocd 8080:443
```

**Note:** Keep this terminal open. Open a new terminal for subsequent commands.

### 4.3 Access the UI

1. Open your browser
2. Navigate to: `https://localhost:8080`
3. Accept the self-signed certificate warning
4. Log in with:
   - **Username:** `admin`
   - **Password:** (from step 4.1)

**Tip:** Bookmark this URL for easy access during the workshop.

## Step 5: Install ArgoCD CLI (Optional)

The ArgoCD CLI makes it easier to manage applications from the command line.

### 5.1 Install CLI

See [Prerequisites](00-prerequisites.md#6-argocd-cli) for installation instructions.

### 5.2 Login via CLI

In a new terminal (keep port-forward running):

```bash
argocd login localhost:8080 --insecure
```

**Credentials:**
- Username: `admin`
- Password: (from step 4.1)

### 5.3 Verify CLI Access

```bash
argocd cluster list
argocd app list
```

## Step 6: Deploy First Test Application

Let's verify everything works by deploying a simple nginx application.

### 6.1 Update Application YAML

Open `module-01-gitops-argocd-intro/examples/nginx-app/argocd-application.yaml` and update the `repoURL`:

```yaml
spec:
  source:
    repoURL: https://github.com/YOUR_USERNAME/argocd-ansible-workshop
```

Replace `YOUR_USERNAME` with your GitHub username.

### 6.2 Commit and Push

```bash
git add module-01-gitops-argocd-intro/examples/nginx-app/argocd-application.yaml
git commit -m "Update ArgoCD application with my fork URL"
git push origin main
```

### 6.3 Add Repository to ArgoCD (CRITICAL STEP!)

Before creating the application, you must tell ArgoCD about your Git repository:

**For the main workshop repository (public):**
```bash
argocd repo add https://github.com/fimedialab/argocd-ansible-workshop
```

**For your forked repository (if you forked it):**
```bash
# Public fork
argocd repo add https://github.com/YOUR_USERNAME/argocd-ansible-workshop

# Private fork (requires GitHub Personal Access Token)
argocd repo add https://github.com/YOUR_USERNAME/argocd-ansible-workshop \
  --username YOUR_USERNAME \
  --password YOUR_GITHUB_TOKEN
```

**Creating a GitHub Personal Access Token (if needed for private repos):**
1. Go to GitHub → Settings → Developer settings → Personal access tokens
2. Click "Generate new token (classic)"
3. Name: "ArgoCD Workshop"
4. Scopes: Select `repo` (full control of private repositories)
5. Click "Generate token"
6. Copy the token (you won't see it again!)

**Verify repository was added:**
```bash
argocd repo list
```

You should see your repository listed with "CONNECTION STATUS: Successful".

**Via UI (Alternative):**
1. Open ArgoCD UI: https://localhost:8080
2. Go to **Settings** → **Repositories** → **Connect Repo**
3. Enter repository URL
4. Add credentials if private
5. Click **Connect**

### 6.4 Create Application in ArgoCD

**Via CLI:**
```bash
kubectl apply -f module-01-gitops-argocd-intro/examples/nginx-app/argocd-application.yaml
```

**Via UI:**
1. Click "New App" in ArgoCD UI
2. Fill in the details:
   - **Application Name:** nginx-app
   - **Project:** default
   - **Sync Policy:** Automatic
   - **Repository URL:** https://github.com/YOUR_USERNAME/argocd-ansible-workshop
   - **Path:** module-01-gitops-argocd-intro/examples/nginx-app
   - **Cluster:** https://kubernetes.default.svc
   - **Namespace:** default
3. Click "Create"

### 6.5 Verify Deployment

```bash
# Check ArgoCD application
argocd app get nginx-app
# or via kubectl
kubectl get applications -n argocd

# Check deployed resources
kubectl get deployments
kubectl get pods
kubectl get services
```

**Expected:** All resources should be deployed successfully. If you see the "Repository not found" error, go back to step 6.3 and ensure the repository was added to ArgoCD.

### 6.6 Access the Application

```bash
kubectl port-forward svc/nginx-service 8081:80
```

Open browser to `http://localhost:8081` - you should see nginx welcome page.

## Step 7: Automated Setup (Alternative)

If you prefer automated setup, use the provided script:

```bash
./scripts/setup-environment.sh
```

This script:
- Checks prerequisites
- Creates kind cluster
- Installs ArgoCD
- Displays admin password

## Verification Checklist

Ensure all of the following are working:

- [ ] kind cluster is running (`kind get clusters`)
- [ ] kubectl can connect (`kubectl get nodes`)
- [ ] ArgoCD namespace exists (`kubectl get ns argocd`)
- [ ] All ArgoCD pods are running (`kubectl get pods -n argocd`)
- [ ] ArgoCD UI is accessible at `https://localhost:8080`
- [ ] You can log in to ArgoCD UI
- [ ] ArgoCD CLI is installed and authenticated (optional)
- [ ] Test nginx application is deployed and healthy

## Troubleshooting

### Cluster Creation Fails

**Issue:** `kind create cluster` fails

**Solutions:**
```bash
# Ensure Docker is running
docker ps

# Delete existing cluster if any
kind delete cluster --name argocd-workshop

# Try creating again
kind create cluster --config module-01-gitops-argocd-intro/setup/kind-cluster.yaml
```

### Pods Not Starting

**Issue:** ArgoCD pods stuck in `Pending` or `CrashLoopBackOff`

**Solutions:**
```bash
# Check pod status
kubectl get pods -n argocd

# Describe problematic pod
kubectl describe pod <pod-name> -n argocd

# Check logs
kubectl logs <pod-name> -n argocd

# Common fix: Delete and recreate
kubectl delete pod <pod-name> -n argocd
```

### Cannot Access ArgoCD UI

**Issue:** Browser cannot connect to `localhost:8080`

**Solutions:**
```bash
# Ensure port-forward is running
kubectl port-forward svc/argocd-server -n argocd 8080:443

# Try different port
kubectl port-forward svc/argocd-server -n argocd 8888:443
# Then access: https://localhost:8888

# Check if argocd-server service exists
kubectl get svc -n argocd argocd-server
```

### Password Not Working

**Issue:** Admin password is rejected

**Solutions:**
```bash
# Retrieve password again
kubectl -n argocd get secret argocd-initial-admin-secret -o jsonpath="{.data.password}" | base64 -d && echo

# Reset admin password
argocd account update-password
```

### Application Won't Sync

**Issue:** Application shows "OutOfSync" and won't sync

**Solutions:**
```bash
# Check application status
argocd app get nginx-app

# Manual sync
argocd app sync nginx-app

# Check for errors
kubectl describe application nginx-app -n argocd

# Verify repository is accessible
argocd repo list
```

## Cleanup

To remove the workshop environment:

```bash
# Delete kind cluster
kind delete cluster --name argocd-workshop

# Verify deletion
kind get clusters
```

**Note:** This deletes everything. You'll need to run setup again to continue the workshop.

## Next Steps

Congratulations! Your environment is ready.

1. **Review** the [Workshop Outline](workshop-outline.md) to understand the learning path
2. **Start** [Module 1: GitOps & ArgoCD Introduction](../module-01-gitops-argocd-intro/README.md)
3. **Join** the community discussions (if available)

## Tips for Workshop Success

- **Take Notes:** Document your learnings and questions
- **Experiment:** Try variations of examples
- **Use Git:** Commit your changes regularly
- **Ask Questions:** Leverage community resources
- **Practice:** Repetition builds understanding

## Additional Resources

- [kind Documentation](https://kind.sigs.k8s.io/)
- [ArgoCD Getting Started](https://argo-cd.readthedocs.io/en/stable/getting_started/)
- [kubectl Cheat Sheet](https://kubernetes.io/docs/reference/kubectl/cheatsheet/)

---

**Ready to learn?** Head to [Module 1](../module-01-gitops-argocd-intro/README.md) and start your GitOps journey!
