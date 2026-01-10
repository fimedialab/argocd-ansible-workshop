# Module 1: Lab Guide - Hands-On Exercises

## Lab Overview

This lab guide provides step-by-step hands-on exercises to help you practice GitOps with ArgoCD. You'll set up a local Kubernetes cluster, install ArgoCD, and deploy your first application using GitOps principles.

**Total Time:** 60-90 minutes

**Prerequisites:**
- All tools installed (Docker, kubectl, kind, Git)
- GitHub account created
- Basic command line skills

---

## Lab 1: Setup Local Kubernetes Cluster

**Objective:** Create a local Kubernetes cluster using kind that will host ArgoCD and your applications.

**Time:** 10 minutes

### Step 1.1: Verify Prerequisites

Check that all required tools are installed:

```bash
# Verify Docker
docker --version
docker ps

# Verify kubectl
kubectl version --client

# Verify kind
kind version

# Verify Git
git --version
```

**Expected:** All commands should return version information without errors.

### Step 1.2: Review kind Configuration

Examine the cluster configuration file:

```bash
cd module-01-gitops-argocd-intro
cat setup/kind-cluster.yaml
```

**Understanding the config:**
- Creates a cluster named `argocd-workshop`
- Single control-plane node
- Port mappings for HTTP (80) and HTTPS (443)
- Labels node for ingress

### Step 1.3: Create the Cluster

```bash
kind create cluster --config setup/kind-cluster.yaml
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
You can now use your cluster with:

kubectl cluster-info --context kind-argocd-workshop
```

### Step 1.4: Verify Cluster

```bash
# Check cluster info
kubectl cluster-info

# List nodes
kubectl get nodes

# Verify you can create resources
kubectl get namespaces
```

**Expected:** You should see:
- Cluster info with API server address
- One node in Ready state
- List of default namespaces (default, kube-system, etc.)

### Step 1.5: Explore the Cluster

```bash
# List all pods in all namespaces
kubectl get pods -A

# View cluster resources
kubectl top nodes 2>/dev/null || echo "Metrics server not installed (this is OK)"

# Check available storage classes
kubectl get storageclass
```

**Checkpoint:** ✅ Cluster created and accessible via kubectl

---

## Lab 2: Install and Configure ArgoCD

**Objective:** Install ArgoCD in your Kubernetes cluster and access it via UI and CLI.

**Time:** 15 minutes

### Step 2.1: Create ArgoCD Namespace

```bash
kubectl create namespace argocd
```

**Verify:**
```bash
kubectl get namespace argocd
```

### Step 2.2: Install ArgoCD

```bash
kubectl apply -n argocd -f https://raw.githubusercontent.com/argoproj/argo-cd/stable/manifests/install.yaml
```

**What this installs:**
- ArgoCD API Server
- Repository Server
- Application Controller
- Redis
- Dex (SSO)
- UI components

**Expected Output:** You'll see multiple resources created (deployments, services, configmaps, etc.)

### Step 2.3: Wait for Pods to be Ready

```bash
echo "Waiting for ArgoCD pods to be ready (this may take 2-3 minutes)..."
kubectl wait --for=condition=Ready pods --all -n argocd --timeout=300s
```

**Alternative** - Watch pods in real-time:
```bash
watch kubectl get pods -n argocd
# Press Ctrl+C when all pods are Running
```

**Verify all components:**
```bash
kubectl get all -n argocd
```

**Expected:** All pods should show `Running` status and `1/1` or `2/2` ready.

### Step 2.4: Get Initial Admin Password

```bash
# Get the password
ARGOCD_PASSWORD=$(kubectl -n argocd get secret argocd-initial-admin-secret -o jsonpath="{.data.password}" | base64 -d)
echo "ArgoCD Admin Password: $ARGOCD_PASSWORD"

# Save it for later
echo $ARGOCD_PASSWORD > /tmp/argocd-password.txt
```

**Important:** Save this password - you'll need it to log in!

### Step 2.5: Access ArgoCD UI

**Start port-forward (keep this running in a separate terminal):**
```bash
kubectl port-forward svc/argocd-server -n argocd 8080:443
```

**In your browser:**
1. Navigate to `https://localhost:8080`
2. Accept the self-signed certificate warning
   - Chrome: Click "Advanced" → "Proceed to localhost"
   - Firefox: Click "Advanced" → "Accept the Risk"
3. Login with:
   - **Username:** `admin`
   - **Password:** (from step 2.4)

**Expected:** You should see the ArgoCD dashboard with "Applications" view.

### Step 2.6: Install ArgoCD CLI (Optional but Recommended)

**macOS:**
```bash
brew install argocd
```

**Linux:**
```bash
curl -sSL -o argocd-linux-amd64 https://github.com/argoproj/argo-cd/releases/latest/download/argocd-linux-amd64
sudo install -m 555 argocd-linux-amd64 /usr/local/bin/argocd
rm argocd-linux-amd64
```

**Verify installation:**
```bash
argocd version --client
```

### Step 2.7: Login via CLI

**Open a new terminal** (keep port-forward running in the first terminal):

```bash
# Login
argocd login localhost:8080 --insecure

# Enter credentials when prompted:
# Username: admin
# Password: (from step 2.4)
```

**Verify login:**
```bash
# List applications (should be empty)
argocd app list

# List clusters
argocd cluster list
```

**Expected:** Login successful, commands work without errors.

**Checkpoint:** ✅ ArgoCD installed, UI accessible, CLI configured

---

## Lab 3: Deploy Your First Application

**Objective:** Deploy a sample nginx application using ArgoCD and the GitOps workflow.

**Time:** 20 minutes

### Step 3.1: Fork the Workshop Repository (if you haven't)

1. Go to the workshop repository on GitHub
2. Click "Fork" in the top-right
3. Select your account

**Clone your fork:**
```bash
cd ~
git clone https://github.com/YOUR_USERNAME/argocd-ansible-workshop.git
cd argocd-ansible-workshop
```

**Important:** Replace `YOUR_USERNAME` with your actual GitHub username!

### Step 3.2: Examine the Application Manifests

```bash
cd module-01-gitops-argocd-intro/examples/nginx-app

# View the deployment
cat deployment.yaml

# View the service
cat service.yaml

# View the ArgoCD application
cat argocd-application.yaml
```

**Understanding the files:**
- `deployment.yaml`: Defines 2 nginx pods
- `service.yaml`: Exposes nginx on port 80
- `argocd-application.yaml`: Tells ArgoCD how to deploy

### Step 3.3: Update Repository URL

**Important:** You must update the `argocd-application.yaml` to point to YOUR fork!

**Edit the file:**
```bash
# Using vi
vi argocd-application.yaml

# Or nano
nano argocd-application.yaml

# Or any text editor
code argocd-application.yaml
```

**Change this line:**
```yaml
spec:
  source:
    repoURL: https://github.com/YOUR_USERNAME/argocd-ansible-workshop
```

**Replace `YOUR_USERNAME` with your GitHub username!**

**Save the file.**

### Step 3.4: Commit and Push Your Changes

```bash
cd ~/argocd-ansible-workshop

# Add the file
git add module-01-gitops-argocd-intro/examples/nginx-app/argocd-application.yaml

# Commit
git commit -m "Update ArgoCD application to use my fork"

# Push to your fork
git push origin main
```

### Step 3.5: Create the Application in ArgoCD

**Method 1: Using kubectl (Recommended - GitOps way!)**
```bash
kubectl apply -f module-01-gitops-argocd-intro/examples/nginx-app/argocd-application.yaml
```

**Method 2: Using ArgoCD CLI**
```bash
argocd app create nginx-app \
  --repo https://github.com/YOUR_USERNAME/argocd-ansible-workshop \
  --path module-01-gitops-argocd-intro/examples/nginx-app \
  --dest-server https://kubernetes.default.svc \
  --dest-namespace default \
  --sync-policy automated \
  --sync-option CreateNamespace=true
```

**Method 3: Using ArgoCD UI**
1. Click "New App" in UI
2. Fill in:
   - Application Name: `nginx-app`
   - Project: `default`
   - Sync Policy: `Automatic`
   - Repository URL: `https://github.com/YOUR_USERNAME/argocd-ansible-workshop`
   - Path: `module-01-gitops-argocd-intro/examples/nginx-app`
   - Cluster URL: `https://kubernetes.default.svc`
   - Namespace: `default`
3. Click "Create"

### Step 3.6: Watch the Deployment

**In ArgoCD UI:**
- You should see the `nginx-app` appear
- Click on it to see the resource tree
- Watch as it syncs and becomes healthy

**Via CLI:**
```bash
# Watch sync status
argocd app get nginx-app --refresh

# Or use kubectl
kubectl get application nginx-app -n argocd -w
```

**Via kubectl (see actual resources):**
```bash
# Watch deployment
kubectl get deployments -w

# In another terminal, watch pods
kubectl get pods -w
```

### Step 3.7: Verify the Application

```bash
# Check deployment
kubectl get deployment nginx-deployment

# Check pods (should be 2)
kubectl get pods -l app=nginx

# Check service
kubectl get service nginx-service

# Describe the deployment
kubectl describe deployment nginx-deployment
```

**Expected:**
- Deployment: 2/2 ready replicas
- Pods: 2 pods running
- Service: ClusterIP service on port 80

### Step 3.8: Access the Application

```bash
# Port-forward to the service
kubectl port-forward svc/nginx-service 8081:80
```

**In a new terminal or browser:**
```bash
# Using curl
curl http://localhost:8081

# Or open in browser
open http://localhost:8081  # macOS
xdg-open http://localhost:8081  # Linux
```

**Expected:** You should see the nginx welcome page!

**Checkpoint:** ✅ Application deployed via ArgoCD and accessible

---

## Lab 4: Test GitOps Workflow

**Objective:** Experience the GitOps workflow by making changes via Git and observing automatic sync.

**Time:** 15 minutes

### Step 4.1: Modify the Application in Git

Let's increase the number of nginx replicas from 2 to 4.

```bash
cd ~/argocd-ansible-workshop/module-01-gitops-argocd-intro/examples/nginx-app

# Edit deployment.yaml
vi deployment.yaml  # or your preferred editor
```

**Change this line:**
```yaml
spec:
  replicas: 2
```

**To:**
```yaml
spec:
  replicas: 4
```

**Save the file.**

### Step 4.2: Commit and Push the Change

```bash
cd ~/argocd-ansible-workshop

# Add the change
git add module-01-gitops-argocd-intro/examples/nginx-app/deployment.yaml

# Commit with descriptive message
git commit -m "Scale nginx deployment from 2 to 4 replicas"

# Push to GitHub
git push origin main
```

### Step 4.3: Observe Automatic Sync

**In ArgoCD UI:**
- Wait up to 3 minutes (default polling interval)
- You'll see the app become "OutOfSync"
- Then automatically sync (green "Synced" status)
- Watch new pods being created in the resource tree

**Manually trigger refresh (optional):**
```bash
# Force ArgoCD to check for changes immediately
argocd app get nginx-app --refresh
```

**Watch pods scale up:**
```bash
kubectl get pods -l app=nginx -w
```

**Expected:** You'll see 2 new pods being created, ending with 4 total pods running.

### Step 4.4: Verify the Change

```bash
# Check replica count
kubectl get deployment nginx-deployment

# List all nginx pods
kubectl get pods -l app=nginx
```

**Expected:**
```
NAME                                READY   STATUS    RESTARTS   AGE
nginx-deployment-xxxxx-yyyyy        1/1     Running   0          5m
nginx-deployment-xxxxx-zzzzz        1/1     Running   0          5m
nginx-deployment-xxxxx-aaaaa        1/1     Running   0          30s
nginx-deployment-xxxxx-bbbbb        1/1     Running   0          30s
```

### Step 4.5: Test Self-Healing

Now let's test ArgoCD's self-healing by making a manual change to the cluster.

**Manually scale down (breaking GitOps!):**
```bash
kubectl scale deployment nginx-deployment --replicas=2
```

**Watch what happens:**
```bash
# Watch pods
kubectl get pods -l app=nginx -w
```

**Expected:**
- Pods will scale down to 2
- Within 5 seconds, ArgoCD detects drift
- ArgoCD automatically scales back to 4 (self-heal)
- You'll see 2 new pods created again

**View in UI:**
- Application briefly shows "OutOfSync"
- Quickly returns to "Synced" (self-heal in action)

**Important lesson:** This demonstrates why you should NEVER use kubectl to make changes in a GitOps environment - all changes should go through Git!

**Checkpoint:** ✅ GitOps workflow working - changes via Git automatically applied

---

## Lab 5: Explore ArgoCD Features

**Objective:** Familiarize yourself with ArgoCD's UI and CLI capabilities.

**Time:** 10 minutes

### Step 5.1: Explore the UI

**In ArgoCD UI (https://localhost:8080):**

1. **Applications View:**
   - See all your applications
   - Sync status, health status
   - Last sync time

2. **Application Details (click on nginx-app):**
   - Resource tree view (visual representation)
   - Network view (shows relationships)
   - Pod logs (click on a pod, then "Logs")
   - Events
   - Manifest (actual YAML deployed)

3. **Try These:**
   - Click "Refresh" to manually check Git
   - Click "Sync" to manually trigger sync
   - Click "App Diff" to see differences between Git and cluster
   - Click "App Details" to see sync policy settings

### Step 5.2: Explore CLI Commands

```bash
# Get detailed application info
argocd app get nginx-app

# Show differences between Git and cluster
argocd app diff nginx-app

# View sync history
argocd app history nginx-app

# View application logs
argocd app logs nginx-app

# View specific resource
argocd app manifests nginx-app | grep -A 20 "kind: Deployment"
```

### Step 5.3: Check Application Health

```bash
# Watch application health
argocd app wait nginx-app --health

# Get resource details
kubectl describe application nginx-app -n argocd
```

### Step 5.4: View ArgoCD Server Metrics

```bash
# Check ArgoCD components
kubectl get pods -n argocd

# View ArgoCD logs
kubectl logs -n argocd -l app.kubernetes.io/name=argocd-server --tail=50

# Application controller logs (reconciliation)
kubectl logs -n argocd -l app.kubernetes.io/name=argocd-application-controller --tail=50
```

**Checkpoint:** ✅ Familiar with ArgoCD UI and CLI

---

## Challenge Exercises

Test your understanding with these challenges!

### Challenge 1: Deploy a Custom Application

**Task:** Create a new application that deploys a different image.

**Requirements:**
1. Create a new directory: `module-01-gitops-argocd-intro/examples/my-app/`
2. Create deployment.yaml for an `httpd` (Apache) web server
3. Create service.yaml to expose it
4. Create argocd-application.yaml
5. Commit to Git and deploy via ArgoCD

**Hints:**
- Use `httpd:2.4` image
- Use port 80
- Name it `my-app`

**Validation:**
- Application shows in ArgoCD as Synced and Healthy
- You can access it via port-forward

### Challenge 2: Configure Manual Sync

**Task:** Modify the nginx-app to use manual sync instead of automatic.

**Requirements:**
1. Edit `argocd-application.yaml`
2. Remove or comment out the `syncPolicy.automated` section
3. Commit and push
4. Make a change to deployment (e.g., replicas: 5)
5. Observe that ArgoCD does NOT automatically sync
6. Manually sync via UI or CLI

**Validation:**
- Application shows "OutOfSync" after Git change
- Stays OutOfSync until you manually sync
- Successfully syncs when you trigger it

### Challenge 3: Implement Sync Waves

**Task:** Add sync wave annotations to ensure service is created before deployment.

**Requirements:**
1. Add annotation to service.yaml: `argocd.argoproj.io/sync-wave: "1"`
2. Add annotation to deployment.yaml: `argocd.argoproj.io/sync-wave: "2"`
3. Commit, push, and sync
4. Observe order in UI

**Hints:**
- Annotations go in `metadata.annotations`
- Lower wave number = created first

**Validation:**
- Service is created/updated before deployment
- Visible in sync operation details in UI

### Challenge 4: Add Health Check

**Task:** Add a readiness probe to the nginx deployment.

**Requirements:**
1. Add readiness probe to nginx container:
   ```yaml
   readinessProbe:
     httpGet:
       path: /
       port: 80
     initialDelaySeconds: 5
     periodSeconds: 10
   ```
2. Commit and push
3. Observe health status in ArgoCD

**Validation:**
- Pods show "1/1 Ready" only after passing probe
- ArgoCD shows healthy status

### Challenge 5: Rollback

**Task:** Make a breaking change and rollback to a previous version.

**Steps:**
1. Change nginx image to `nginx:invalid-tag`
2. Commit and push
3. Watch the deployment fail
4. Rollback using ArgoCD

**Commands for rollback:**
```bash
# View history
argocd app history nginx-app

# Rollback to previous version
argocd app rollback nginx-app <history-id>
```

**Validation:**
- Application returns to healthy state
- Running correct nginx version

---

## Lab Cleanup (Optional)

If you want to clean up and start fresh:

### Remove Application
```bash
# Via CLI
argocd app delete nginx-app

# Or via kubectl
kubectl delete application nginx-app -n argocd
```

### Remove ArgoCD
```bash
kubectl delete namespace argocd
```

### Delete Cluster
```bash
kind delete cluster --name argocd-workshop
```

---

## Troubleshooting Guide

### Application Stuck in "Progressing"

**Problem:** Application never becomes healthy

**Solutions:**
```bash
# Check pod status
kubectl get pods

# Check pod logs
kubectl logs <pod-name>

# Check events
kubectl get events --sort-by='.lastTimestamp'

# Check ArgoCD app details
argocd app get nginx-app
```

### Pods in CrashLoopBackOff

**Problem:** Pods keep restarting

**Solutions:**
```bash
# View pod logs
kubectl logs <pod-name>

# View previous logs
kubectl logs <pod-name> --previous

# Describe pod
kubectl describe pod <pod-name>
```

### Application Won't Sync

**Problem:** "OutOfSync" but won't sync

**Solutions:**
```bash
# Check for errors
argocd app get nginx-app

# Try manual sync
argocd app sync nginx-app

# Check if repo is accessible
argocd repo list

# Force refresh
argocd app get nginx-app --hard-refresh
```

### Cannot Access UI

**Problem:** Port-forward not working

**Solutions:**
```bash
# Kill existing port-forward
pkill -f "port-forward.*argocd-server"

# Start new port-forward
kubectl port-forward svc/argocd-server -n argocd 8080:443

# Try different port
kubectl port-forward svc/argocd-server -n argocd 9090:443
```

---

## Summary

Congratulations! You've completed Module 1 labs. You now know how to:

- ✅ Create a Kubernetes cluster with kind
- ✅ Install and access ArgoCD
- ✅ Deploy applications using GitOps
- ✅ Make changes via Git and see automatic sync
- ✅ Understand self-healing and drift detection
- ✅ Use ArgoCD UI and CLI

## Next Steps

1. Complete the challenge exercises
2. Review [lecture-notes.md](lecture-notes.md) for any concepts you're unsure about
3. Check solutions in `solutions/exercise-01-solution.md`
4. Proceed to [Module 2: Deployment Patterns](../module-02-deployment-patterns/README.md)

## Additional Practice

Try these on your own:

- Deploy a multi-tier application (frontend + backend + database)
- Set up multiple environments (dev, staging, prod) in separate namespaces
- Configure notifications (requires additional setup)
- Experiment with different sync options
- Try App of Apps pattern (preview of Module 3)

---

**Great job on completing the labs!** 🎉 You're now ready for more advanced GitOps patterns!
