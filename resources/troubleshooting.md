# Troubleshooting Guide

Common issues and solutions for the ArgoCD & Ansible Workshop.

## Table of Contents
1. [Environment Setup Issues](#environment-setup-issues)
2. [ArgoCD Issues](#argocd-issues)
3. [Kubernetes Issues](#kubernetes-issues)
4. [Git/GitHub Issues](#gitgithub-issues)
5. [Ansible Issues](#ansible-issues)
6. [Network Issues](#network-issues)

---

## Environment Setup Issues

### Docker Not Running

**Symptoms:**
- `Cannot connect to the Docker daemon`
- `docker ps` fails

**Solutions:**

**macOS/Windows:**
```bash
# Start Docker Desktop application
# Check system tray for Docker icon
```

**Linux:**
```bash
# Start Docker service
sudo systemctl start docker

# Enable Docker to start on boot
sudo systemctl enable docker

# Add user to docker group (logout/login required)
sudo usermod -aG docker $USER
newgrp docker  # Or logout and login
```

**Verify:**
```bash
docker ps
docker run hello-world
```

### kind Cluster Won't Create

**Symptoms:**
- `failed to create cluster`
- `node(s) already exist`

**Solutions:**

```bash
# Delete existing cluster
kind delete cluster --name argocd-workshop

# Ensure Docker has enough resources (Docker Desktop)
# Settings → Resources → increase CPU and Memory

# Check Docker is running
docker ps

# Try creating again
kind create cluster --config module-01-gitops-argocd-intro/setup/kind-cluster.yaml

# If still failing, check Docker logs
docker logs <container-id>
```

### kubectl Cannot Connect to Cluster

**Symptoms:**
- `The connection to the server localhost:8080 was refused`
- `Unable to connect to the server`

**Solutions:**

```bash
# Verify cluster exists
kind get clusters

# Check kubectl context
kubectl config current-context

# Should be: kind-argocd-workshop
# If not, switch to it:
kubectl config use-context kind-argocd-workshop

# Verify cluster is running
docker ps | grep kindest

# If cluster is running but still can't connect, recreate it
kind delete cluster --name argocd-workshop
kind create cluster --config module-01-gitops-argocd-intro/setup/kind-cluster.yaml
```

---

## ArgoCD Issues

### ArgoCD Pods Not Starting

**Symptoms:**
- Pods stuck in `Pending`, `CrashLoopBackOff`, or `ImagePullBackOff`
- Installation appears to hang

**Diagnosis:**

```bash
# Check pod status
kubectl get pods -n argocd

# Describe problematic pod
kubectl describe pod <pod-name> -n argocd

# Check logs
kubectl logs <pod-name> -n argocd

# Check events
kubectl get events -n argocd --sort-by='.lastTimestamp'
```

**Solutions:**

**Insufficient Resources:**
```bash
# Check node resources
kubectl top nodes

# If using Docker Desktop, increase CPU/Memory:
# Settings → Resources → CPU: 4, Memory: 8GB

# Restart Docker Desktop
```

**Image Pull Issues:**
```bash
# Check internet connection
ping google.com

# Check if image exists
docker pull quay.io/argoproj/argocd:latest

# Manually pull images
kubectl get pods -n argocd -o jsonpath='{.items[*].spec.containers[*].image}' | tr ' ' '\n' | xargs -I {} docker pull {}
```

**Pods Stuck Pending:**
```bash
# Delete and recreate pod
kubectl delete pod <pod-name> -n argocd

# Or reinstall ArgoCD
kubectl delete namespace argocd
bash module-01-gitops-argocd-intro/setup/install-argocd.sh
```

### Cannot Access ArgoCD UI

**Symptoms:**
- Browser shows "Connection refused" or "This site can't be reached"
- `localhost:8080` not accessible

**Solutions:**

**Port-forward not running:**
```bash
# Check if port-forward is running
ps aux | grep "port-forward.*argocd"

# Kill existing port-forwards
pkill -f "port-forward.*argocd"

# Start new port-forward
kubectl port-forward svc/argocd-server -n argocd 8080:443

# Keep this terminal open
```

**Wrong port:**
```bash
# Try different port
kubectl port-forward svc/argocd-server -n argocd 9090:443

# Access: https://localhost:9090
```

**Service doesn't exist:**
```bash
# Verify service exists
kubectl get svc -n argocd argocd-server

# If missing, reinstall ArgoCD
kubectl delete namespace argocd
bash module-01-gitops-argocd-intro/setup/install-argocd.sh
```

**Certificate issues:**
- In browser, click "Advanced" → "Proceed to localhost"
- Or use `--insecure` flag for CLI

### Admin Password Not Working

**Symptoms:**
- Login fails with correct username/password
- "Invalid username or password" error

**Solutions:**

```bash
# Retrieve password again
kubectl -n argocd get secret argocd-initial-admin-secret -o jsonpath="{.data.password}" | base64 -d && echo

# Copy the EXACT output (no extra spaces)

# If secret doesn't exist (already deleted)
# Reset admin password
kubectl -n argocd patch secret argocd-secret \
  -p '{"stringData": {
    "admin.password": "$2a$10$rRyBsGSHK6.uc8fntPwVIuLVHgsAhAX7TcdrqW/RADU0uh7CaChLa",
    "admin.passwordMtime": "'$(date +%FT%T%Z)'"
  }}'

# New password: admin
# Login and change it immediately
```

### Application Stuck in "Progressing"

**Symptoms:**
- Application shows "Progressing" state indefinitely
- Resources not becoming "Healthy"

**Diagnosis:**

```bash
# Check application details
argocd app get <app-name>

# Check actual pod status
kubectl get pods -n <namespace>

# Describe pods
kubectl describe pod <pod-name> -n <namespace>

# Check pod logs
kubectl logs <pod-name> -n <namespace>
```

**Common Causes and Solutions:**

**Image doesn't exist:**
```yaml
# Fix image name in deployment
spec:
  template:
    spec:
      containers:
      - name: app
        image: nginx:1.25  # Use valid tag
```

**Resource limits too low:**
```yaml
# Increase limits
resources:
  requests:
    memory: "128Mi"
    cpu: "100m"
  limits:
    memory: "256Mi"
    cpu: "200m"
```

**Readiness probe failing:**
```bash
# Check probe configuration
kubectl describe pod <pod-name> -n <namespace> | grep -A 10 Readiness

# Fix probe or remove temporarily
```

### Application Shows "Repository Not Found" Error

**Symptoms:**
- Error: `authentication required: Repository not found`
- Application won't sync
- Shows "Failed to load target state"

**This is the most common error for first-time users!**

**Diagnosis:**

```bash
# Check if repository is added to ArgoCD
argocd repo list

# Check application details
argocd app get <app-name>
```

**Solutions:**

**Step 1: Add repository to ArgoCD**
```bash
# For the main workshop repository
argocd repo add https://github.com/fimedialab/argocd-ansible-workshop

# For your fork
argocd repo add https://github.com/YOUR_USERNAME/argocd-ansible-workshop

# For private repositories
argocd repo add https://github.com/YOUR_USERNAME/argocd-ansible-workshop \
  --username YOUR_USERNAME \
  --password YOUR_GITHUB_TOKEN
```

**Step 2: Verify repository was added**
```bash
argocd repo list
# Should show "CONNECTION STATUS: Successful"
```

**Step 3: Update application YAML if needed**
```bash
# Make sure YOUR_USERNAME is replaced with actual username
vi module-01-gitops-argocd-intro/examples/nginx-app/argocd-application.yaml
```

**Step 4: Refresh application**
```bash
argocd app get <app-name> --hard-refresh
argocd app sync <app-name>
```

**See also:** [docs/argocd-repository-setup.md](../docs/argocd-repository-setup.md) for detailed guide.

### Application Shows "OutOfSync"

**Symptoms:**
- Application stuck in "OutOfSync" state
- Won't sync automatically even with auto-sync enabled

**Diagnosis:**

```bash
# Check what's different
argocd app diff <app-name>

# Check sync status
argocd app get <app-name>
```

**Solutions:**

**Git repository not accessible:**
```bash
# Verify repo URL
argocd repo list

# Test repo access
git clone <repo-url>

# Update repo credentials if needed
argocd repo add <repo-url> --username <user> --password <pass>
```

**Manual changes in cluster:**
```bash
# See differences
argocd app diff <app-name>

# Sync with prune to remove manual changes
argocd app sync <app-name> --prune

# Or hard refresh
argocd app get <app-name> --hard-refresh
argocd app sync <app-name> --force
```

**Sync policy issues:**
```bash
# Check sync policy
kubectl get application <app-name> -n argocd -o yaml | grep -A 10 syncPolicy

# Enable auto-sync if desired
argocd app set <app-name> --sync-policy automated
```

---

## Kubernetes Issues

### Pods in CrashLoopBackOff

**Symptoms:**
- Pod repeatedly crashes and restarts
- `CrashLoopBackOff` status

**Diagnosis:**

```bash
# Check pod status
kubectl get pod <pod-name>

# View current logs
kubectl logs <pod-name>

# View previous container logs
kubectl logs <pod-name> --previous

# Describe pod
kubectl describe pod <pod-name>
```

**Common Causes:**

**Application error:**
- Check logs for error messages
- Fix application code or configuration

**Missing dependencies:**
```yaml
# Add init container to wait for dependencies
initContainers:
- name: wait-for-db
  image: busybox
  command: ['sh', '-c', 'until nslookup db-service; do sleep 2; done']
```

**Wrong command:**
```yaml
# Verify command is correct
spec:
  containers:
  - name: app
    image: myapp:1.0
    command: ["/app/start.sh"]  # Ensure this exists and is executable
```

### Pods in ImagePullBackOff

**Symptoms:**
- `ImagePullBackOff` or `ErrImagePull` status
- Image cannot be downloaded

**Diagnosis:**

```bash
# Describe pod
kubectl describe pod <pod-name>

# Look for "Failed to pull image" event
```

**Solutions:**

**Wrong image name/tag:**
```yaml
# Fix image name
spec:
  containers:
  - name: app
    image: nginx:1.25  # Use correct image and tag
```

**Private registry without credentials:**
```bash
# Create docker registry secret
kubectl create secret docker-registry regcred \
  --docker-server=<registry-url> \
  --docker-username=<username> \
  --docker-password=<password>

# Use in pod
spec:
  imagePullSecrets:
  - name: regcred
  containers:
  - name: app
    image: private-registry.com/myapp:1.0
```

**Network issues:**
```bash
# Test from within cluster
kubectl run test --image=busybox -it --rm -- wget -O- https://registry.hub.docker.com/

# Check DNS
kubectl run test --image=busybox -it --rm -- nslookup google.com
```

### Service Not Accessible

**Symptoms:**
- Cannot access service via ClusterIP
- Port-forward times out

**Diagnosis:**

```bash
# Check service exists
kubectl get svc <service-name>

# Check endpoints (should list pod IPs)
kubectl get endpoints <service-name>

# Describe service
kubectl describe svc <service-name>
```

**Solutions:**

**No endpoints:**
```bash
# Check pod selector matches
kubectl get svc <service-name> -o yaml | grep selector
kubectl get pods --show-labels

# Fix selector in service to match pod labels
```

**Wrong port:**
```yaml
# Verify ports match
spec:
  ports:
  - port: 80         # Service port
    targetPort: 80   # Pod port (must match container port)
```

**Pods not ready:**
```bash
# Check pod readiness
kubectl get pods

# Fix readiness probe or wait for pods to be ready
```

---

## Git/GitHub Issues

### Repository Not Accessible

**Symptoms:**
- ArgoCD can't pull from Git
- "Repository not found" error

**Solutions:**

**Wrong URL:**
```bash
# Verify URL is correct
git clone <repo-url>

# Update ArgoCD app
argocd app set <app-name> --repo <correct-url>
```

**Private repository:**
```bash
# Add repository with credentials
argocd repo add <repo-url> --username <user> --password <token>

# Or use SSH key
argocd repo add <repo-url> --ssh-private-key-path ~/.ssh/id_rsa
```

**Network issues:**
```bash
# Test from cluster
kubectl run test --image=alpine/git -it --rm -- git clone <repo-url>
```

### Wrong Repository URL in Application

**Symptoms:**
- Application points to wrong fork
- "YOUR_USERNAME" still in config

**Solutions:**

```bash
# Update application YAML
cd ~/argocd-ansible-workshop/module-01-gitops-argocd-intro/examples/nginx-app

# Edit argocd-application.yaml
vi argocd-application.yaml

# Change:
# repoURL: https://github.com/YOUR_USERNAME/argocd-ansible-workshop
# To:
# repoURL: https://github.com/your-actual-username/argocd-ansible-workshop

# Commit and push
git add argocd-application.yaml
git commit -m "Fix repository URL"
git push origin main

# Reapply
kubectl apply -f argocd-application.yaml
```

### Git Credentials Issues

**Symptoms:**
- "Authentication failed"
- Can't push to repository

**Solutions:**

```bash
# Check Git credentials
git config --global user.name
git config --global user.email

# Set if missing
git config --global user.name "Your Name"
git config --global user.email "your@email.com"

# For HTTPS (use Personal Access Token, not password)
# GitHub Settings → Developer settings → Personal access tokens
# Use token as password

# For SSH
ssh-keygen -t ed25519 -C "your@email.com"
cat ~/.ssh/id_ed25519.pub
# Add to GitHub: Settings → SSH and GPG keys
```

---

## Ansible Issues

### "Host is unreachable"

**Symptoms:**
- Ansible can't connect to hosts
- SSH connection failures

**Solutions:**

```bash
# Test SSH manually
ssh user@hostname

# Check inventory
ansible all --list-hosts

# Test ping
ansible all -m ping

# Specify SSH key
ansible all -m ping --private-key ~/.ssh/id_rsa

# Specify user
ansible all -m ping -u ubuntu
```

### "Permission denied"

**Symptoms:**
- Can't execute tasks with sudo
- Permission errors

**Solutions:**

```bash
# Use become
ansible all -m apt -a "name=nginx state=present" --become

# In playbook
- hosts: all
  become: yes
  tasks:
    - name: Install nginx
      apt:
        name: nginx

# Check sudoers file on remote host
sudo visudo
# Ensure user has sudo privileges
```

### Module Not Found

**Symptoms:**
- "Module not found" errors
- Collection errors

**Solutions:**

```bash
# Install required collections
ansible-galaxy collection install community.general

# Install from requirements
ansible-galaxy collection install -r requirements.yml

# Verify installation
ansible-galaxy collection list
```

---

## Network Issues

### Port-Forward Disconnects

**Symptoms:**
- Port-forward connection drops
- Need to restart frequently

**Solutions:**

```bash
# Use autossh or watch to restart automatically
while true; do
  kubectl port-forward svc/argocd-server -n argocd 8080:443
  sleep 2
done

# Or use telepresence for better stability
telepresence connect
telepresence intercept argocd-server -n argocd --port 8080:443
```

### DNS Resolution Issues

**Symptoms:**
- Can't resolve hostnames
- Services can't communicate

**Diagnosis:**

```bash
# Test DNS from pod
kubectl run test --image=busybox -it --rm -- nslookup kubernetes.default

# Check CoreDNS pods
kubectl get pods -n kube-system -l k8s-app=kube-dns

# Check CoreDNS logs
kubectl logs -n kube-system -l k8s-app=kube-dns
```

**Solutions:**

```bash
# Restart CoreDNS
kubectl rollout restart deployment/coredns -n kube-system

# Or delete pods
kubectl delete pods -n kube-system -l k8s-app=kube-dns
```

---

## General Debugging Steps

### Systematic Approach

1. **Identify the problem**
   - What's the exact error message?
   - When did it start?
   - What changed?

2. **Check logs**
   ```bash
   kubectl logs <pod-name>
   kubectl logs <pod-name> --previous
   ```

3. **Check events**
   ```bash
   kubectl get events --sort-by='.lastTimestamp'
   kubectl get events -n <namespace>
   ```

4. **Describe resources**
   ```bash
   kubectl describe pod <pod-name>
   kubectl describe deployment <deployment-name>
   ```

5. **Check resource status**
   ```bash
   kubectl get all
   kubectl get all -n <namespace>
   ```

6. **Test connectivity**
   ```bash
   kubectl exec -it <pod-name> -- /bin/sh
   # Inside pod:
   ping google.com
   nslookup kubernetes.default
   curl http://other-service
   ```

### Getting Help

1. **Check workshop documentation**
   - Module README files
   - Lecture notes
   - This troubleshooting guide

2. **Search for error messages**
   - Google the exact error
   - Check ArgoCD GitHub issues
   - Check Kubernetes documentation

3. **Verify your setup**
   - Run `./scripts/verify-prerequisites.sh`
   - Compare with working examples

4. **Start fresh if needed**
   ```bash
   # Clean up and restart
   ./scripts/cleanup.sh
   ./scripts/setup-environment.sh
   ```

---

## Useful Commands for Debugging

```bash
# Get all resources in all namespaces
kubectl get all -A

# Get events sorted by time
kubectl get events --all-namespaces --sort-by='.lastTimestamp'

# Get pod YAML to see full configuration
kubectl get pod <pod-name> -o yaml

# Watch resources in real-time
watch kubectl get pods

# Get resource usage
kubectl top nodes
kubectl top pods

# Port-forward to service for testing
kubectl port-forward svc/<service-name> 8080:80

# Execute commands in pod
kubectl exec -it <pod-name> -- /bin/bash

# Copy files from pod
kubectl cp <pod-name>:/path/to/file ./local-file

# Get cluster info
kubectl cluster-info dump

# Check API server
kubectl get --raw /healthz
```

---

## Still Stuck?

If you've tried everything above and still having issues:

1. **Recreate environment** - Sometimes starting fresh helps
   ```bash
   ./scripts/cleanup.sh
   ./scripts/setup-environment.sh
   ```

2. **Check system resources** - Ensure Docker has enough CPU/Memory

3. **Update tools** - Make sure you're using latest versions
   ```bash
   brew upgrade kubectl kind argocd  # macOS
   ```

4. **Review prerequisites** - See `docs/00-prerequisites.md`

5. **Search workshop issues** - Someone may have had the same problem

Remember: Most issues are configuration or environment-related. Systematic debugging usually reveals the cause!
