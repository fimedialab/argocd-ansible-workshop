# Exercise 1 Solutions: Deploy Your First Application

This document provides detailed solutions for the Module 1 challenge exercises.

---

## Challenge 1 Solution: Deploy a Custom Application

**Task:** Create and deploy a custom application using Apache httpd.

### Step 1: Create Directory Structure

```bash
cd ~/argocd-ansible-workshop
mkdir -p module-01-gitops-argocd-intro/examples/my-app
cd module-01-gitops-argocd-intro/examples/my-app
```

### Step 2: Create deployment.yaml

```yaml
# deployment.yaml
apiVersion: apps/v1
kind: Deployment
metadata:
  name: httpd-deployment
  labels:
    app: httpd
spec:
  replicas: 2
  selector:
    matchLabels:
      app: httpd
  template:
    metadata:
      labels:
        app: httpd
    spec:
      containers:
      - name: httpd
        image: httpd:2.4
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

### Step 3: Create service.yaml

```yaml
# service.yaml
apiVersion: v1
kind: Service
metadata:
  name: httpd-service
  labels:
    app: httpd
spec:
  type: ClusterIP
  selector:
    app: httpd
  ports:
  - protocol: TCP
    port: 80
    targetPort: 80
```

### Step 4: Create argocd-application.yaml

```yaml
# argocd-application.yaml
apiVersion: argoproj.io/v1alpha1
kind: Application
metadata:
  name: my-app
  namespace: argocd
spec:
  project: default
  source:
    repoURL: https://github.com/YOUR_USERNAME/argocd-ansible-workshop
    targetRevision: HEAD
    path: module-01-gitops-argocd-intro/examples/my-app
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

### Step 5: Commit and Push

```bash
cd ~/argocd-ansible-workshop
git add module-01-gitops-argocd-intro/examples/my-app/
git commit -m "Add custom httpd application"
git push origin main
```

### Step 6: Deploy

```bash
kubectl apply -f module-01-gitops-argocd-intro/examples/my-app/argocd-application.yaml
```

### Step 7: Verify

```bash
# Check application status
argocd app get my-app

# Check deployment
kubectl get deployment httpd-deployment

# Check pods
kubectl get pods -l app=httpd

# Access the application
kubectl port-forward svc/httpd-service 8082:80

# In another terminal or browser
curl http://localhost:8082
```

**Expected Output:** You should see "It works!" - the default Apache welcome message.

---

## Challenge 2 Solution: Configure Manual Sync

**Task:** Change nginx-app to use manual sync.

### Step 1: Edit argocd-application.yaml

```bash
cd ~/argocd-ansible-workshop/module-01-gitops-argocd-intro/examples/nginx-app
vi argocd-application.yaml
```

### Step 2: Remove Automated Sync Policy

**Change from:**
```yaml
spec:
  syncPolicy:
    automated:
      prune: true
      selfHeal: true
    syncOptions:
    - CreateNamespace=true
```

**To:**
```yaml
spec:
  syncPolicy:
    syncOptions:
    - CreateNamespace=true
    # No automated section = manual sync
```

### Step 3: Commit and Push

```bash
git add argocd-application.yaml
git commit -m "Change nginx-app to manual sync"
git push origin main
```

### Step 4: Wait for ArgoCD to Detect Change

```bash
# Refresh app to detect changes faster
argocd app get nginx-app --refresh
```

**Note:** The sync policy change itself will auto-apply (ironic!), but future changes will require manual sync.

### Step 5: Make a Test Change

```bash
# Edit deployment to have 5 replicas
vi deployment.yaml
# Change replicas: 2 to replicas: 5

git add deployment.yaml
git commit -m "Scale to 5 replicas"
git push origin main
```

### Step 6: Observe OutOfSync Status

```bash
# Check status (should show OutOfSync)
argocd app get nginx-app --refresh
```

**Expected:** Application shows "OutOfSync" but does NOT automatically sync.

### Step 7: Manual Sync

**Via CLI:**
```bash
argocd app sync nginx-app
```

**Via UI:**
1. Open https://localhost:8080
2. Click on nginx-app
3. Click "Sync" button
4. Click "Synchronize"

**Verify:**
```bash
kubectl get deployment nginx-deployment
# Should now show 5/5 replicas
```

---

## Challenge 3 Solution: Implement Sync Waves

**Task:** Add sync wave annotations to control deployment order.

### Step 1: Edit service.yaml

```bash
cd ~/argocd-ansible-workshop/module-01-gitops-argocd-intro/examples/nginx-app
vi service.yaml
```

**Add annotation:**
```yaml
apiVersion: v1
kind: Service
metadata:
  name: nginx-service
  labels:
    app: nginx
  annotations:
    argocd.argoproj.io/sync-wave: "1"  # Deploy first
spec:
  type: ClusterIP
  selector:
    app: nginx
  ports:
  - protocol: TCP
    port: 80
    targetPort: 80
```

### Step 2: Edit deployment.yaml

```bash
vi deployment.yaml
```

**Add annotation:**
```yaml
apiVersion: apps/v1
kind: Deployment
metadata:
  name: nginx-deployment
  labels:
    app: nginx
  annotations:
    argocd.argoproj.io/sync-wave: "2"  # Deploy second
spec:
  replicas: 2
  # ... rest of the file
```

### Step 3: Commit and Push

```bash
git add service.yaml deployment.yaml
git commit -m "Add sync waves to control deployment order"
git push origin main
```

### Step 4: Trigger Sync and Observe

```bash
# Sync the application
argocd app sync nginx-app

# Watch in real-time
argocd app get nginx-app --refresh
```

**In the UI:**
1. Go to nginx-app
2. Click "Sync"
3. Watch the "Sync Result" panel
4. You'll see Service created/updated before Deployment

**Why this matters:**
- In more complex apps, you might need database to be ready before app
- Or ConfigMaps/Secrets before Deployments
- Sync waves ensure proper ordering

---

## Challenge 4 Solution: Add Health Check

**Task:** Add readiness probe to nginx deployment.

### Step 1: Edit deployment.yaml

```bash
cd ~/argocd-ansible-workshop/module-01-gitops-argocd-intro/examples/nginx-app
vi deployment.yaml
```

### Step 2: Add Readiness Probe

**The probe is already included in the example deployment.yaml, but if it wasn't, add:**

```yaml
spec:
  template:
    spec:
      containers:
      - name: nginx
        image: nginx:1.25
        ports:
        - containerPort: 80
        # Add this readiness probe
        readinessProbe:
          httpGet:
            path: /
            port: 80
          initialDelaySeconds: 5
          periodSeconds: 10
          timeoutSeconds: 3
          successThreshold: 1
          failureThreshold: 3
```

**What this does:**
- **httpGet**: Performs HTTP GET request to / on port 80
- **initialDelaySeconds**: Wait 5 seconds before first probe
- **periodSeconds**: Probe every 10 seconds
- **successThreshold**: 1 success = ready
- **failureThreshold**: 3 failures = not ready

### Step 3: Test with Failing Probe

To see the health check in action, temporarily break it:

```yaml
readinessProbe:
  httpGet:
    path: /nonexistent  # This will fail
    port: 80
```

Commit, push, and watch:
```bash
git add deployment.yaml
git commit -m "Test failing readiness probe"
git push origin main

# Watch pods
kubectl get pods -l app=nginx -w
```

**Expected:** Pods will show `0/1 Ready` because probe is failing.

### Step 4: Fix and Verify

Change back to `path: /` and push again. Pods should become Ready.

---

## Challenge 5 Solution: Rollback

**Task:** Make a breaking change and rollback.

### Step 1: Make Breaking Change

```bash
cd ~/argocd-ansible-workshop/module-01-gitops-argocd-intro/examples/nginx-app
vi deployment.yaml
```

**Change image to invalid tag:**
```yaml
containers:
- name: nginx
  image: nginx:invalid-tag-does-not-exist
```

### Step 2: Commit and Push

```bash
git add deployment.yaml
git commit -m "Break deployment with invalid image"
git push origin main
```

### Step 3: Watch Failure

```bash
# Watch application status
argocd app get nginx-app --refresh

# Watch pods
kubectl get pods -l app=nginx -w
```

**Expected:**
- Pods will show `ImagePullBackOff` or `ErrImagePull`
- ArgoCD will show "Degraded" health status
- Deployment will not complete successfully

### Step 4: View Sync History

```bash
argocd app history nginx-app
```

**Example output:**
```
ID  DATE                           REVISION
3   2024-01-10 14:30:00 +0000 UTC  abc123 (HEAD)    # Current (broken)
2   2024-01-10 14:15:00 +0000 UTC  def456           # Previous (working)
1   2024-01-10 14:00:00 +0000 UTC  ghi789           # Initial
```

### Step 5: Rollback

**Method 1: Using ArgoCD (Recommended)**
```bash
# Rollback to previous revision (ID 2)
argocd app rollback nginx-app 2
```

**Method 2: Using Git (True GitOps Way)**
```bash
cd ~/argocd-ansible-workshop
git log --oneline

# Find the commit before the breaking change
git revert HEAD  # Creates a new commit that undoes the change

# Or reset (rewrites history - use with caution)
# git reset --hard HEAD^
# git push --force origin main
```

**Method 3: Via UI**
1. Open nginx-app in ArgoCD UI
2. Click "History and Rollback"
3. Select previous revision
4. Click "Rollback"

### Step 6: Verify Rollback

```bash
# Check application status
argocd app get nginx-app

# Check pods (should be running now)
kubectl get pods -l app=nginx

# Verify correct image
kubectl get deployment nginx-deployment -o jsonpath='{.spec.template.spec.containers[0].image}'
```

**Expected:** Application is healthy again with correct nginx image.

---

## Additional Practice Exercises

### Exercise 6: Multi-Tier Application

Create a complete web application with:
- Frontend (nginx)
- Backend API (any image)
- Database (postgres or mysql)

**Hints:**
- Use sync waves: DB (wave 1), Backend (wave 2), Frontend (wave 3)
- Use ConfigMaps for configuration
- Use Services to connect components

### Exercise 7: Environment-Specific Configs

Deploy the same app to multiple namespaces:
- dev namespace (1 replica)
- staging namespace (2 replicas)
- prod namespace (3 replicas)

**Hint:** Create separate ArgoCD Applications or use Kustomize (Module 2).

### Exercise 8: Notification on Sync

Set up Slack/Discord notifications for sync events.

**Hint:** Requires configuring ArgoCD notifications ConfigMap.

---

## Common Issues and Solutions

### Issue: Application Stuck in "Progressing"

**Cause:** Pods not becoming ready

**Solution:**
```bash
# Check pod status
kubectl get pods -l app=nginx

# Check pod logs
kubectl logs <pod-name>

# Describe pod for events
kubectl describe pod <pod-name>

# Check readiness probe
kubectl describe deployment nginx-deployment | grep -A 10 "Readiness"
```

### Issue: "OutOfSync" Won't Clear

**Cause:** Cluster state differs from Git

**Solution:**
```bash
# See what's different
argocd app diff nginx-app

# Hard refresh (clears cache)
argocd app get nginx-app --hard-refresh

# Force sync
argocd app sync nginx-app --force

# If needed, prune extra resources
argocd app sync nginx-app --prune
```

### Issue: Cannot Access Application

**Cause:** Service or port-forward issues

**Solution:**
```bash
# Check service exists
kubectl get svc nginx-service

# Check endpoints
kubectl get endpoints nginx-service

# If no endpoints, pods might not be ready
kubectl get pods -l app=nginx

# Try port-forward again
kubectl port-forward svc/nginx-service 8081:80
```

---

## Summary

You've now mastered:
- ✅ Creating custom applications
- ✅ Configuring sync policies
- ✅ Implementing sync waves
- ✅ Adding health checks
- ✅ Performing rollbacks

These are fundamental GitOps skills that you'll use throughout the workshop and in real-world scenarios.

## Next Module

Ready for more? Proceed to [Module 2: Deployment Patterns](../../module-02-deployment-patterns/README.md) to learn about Helm and Kustomize!
