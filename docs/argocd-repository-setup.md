# ArgoCD Repository Configuration Guide

## Problem: Repository Not Found Error

If you see this error:
```
Failed to load target state: failed to generate manifest for source 1 of 1:
rpc error: code = Unknown desc = failed to list refs: authentication required:
Repository not found.
```

This means ArgoCD cannot access your Git repository. Follow these steps to fix it.

---

## Solution: Complete Setup Steps

### Step 1: Verify Your GitHub Repository Exists

First, ensure you have this repository on GitHub:

**Option A: If you forked this workshop repository**
```bash
# Your fork should be at:
# https://github.com/YOUR_USERNAME/argocd-ansible-workshop
```

**Option B: If you're working with this repository directly**
```bash
# Check the current remote
git remote -v

# You should see something like:
# origin  https://github.com/fimedialab/argocd-ansible-workshop (fetch)
# origin  https://github.com/fimedialab/argocd-ansible-workshop (push)
```

### Step 2: Update ArgoCD Application with Correct Repository URL

Edit the ArgoCD application file:

```bash
cd ~/argocd-ansible-workshop/module-01-gitops-argocd-intro/examples/nginx-app
vi argocd-application.yaml
```

**Change line 16 from:**
```yaml
repoURL: https://github.com/YOUR_USERNAME/argocd-ansible-workshop
```

**To your actual repository URL:**
```yaml
# If using the main workshop repo:
repoURL: https://github.com/fimedialab/argocd-ansible-workshop

# Or if you forked it:
repoURL: https://github.com/your-actual-username/argocd-ansible-workshop
```

**Save the file.**

### Step 3: Add Repository to ArgoCD

ArgoCD needs to be told about your Git repository, especially if it's private or you're using a fork.

**For Public Repositories:**
```bash
# Add the repository (no credentials needed for public repos)
argocd repo add https://github.com/fimedialab/argocd-ansible-workshop
```

**For Private Repositories or Your Fork:**
```bash
# Option 1: Using Personal Access Token (Recommended)
argocd repo add https://github.com/your-username/argocd-ansible-workshop \
  --username your-github-username \
  --password YOUR_GITHUB_PERSONAL_ACCESS_TOKEN

# Option 2: Using SSH key
argocd repo add git@github.com:your-username/argocd-ansible-workshop.git \
  --ssh-private-key-path ~/.ssh/id_rsa
```

**Creating a GitHub Personal Access Token:**
1. Go to GitHub → Settings → Developer settings → Personal access tokens → Tokens (classic)
2. Click "Generate new token (classic)"
3. Give it a name like "ArgoCD Workshop"
4. Select scopes: `repo` (all repo permissions)
5. Click "Generate token"
6. **Copy the token** (you won't see it again!)

**Verify repository was added:**
```bash
argocd repo list
```

You should see your repository listed.

### Step 4: Update Application in ArgoCD

Now that ArgoCD knows about the repository, update the application:

```bash
cd ~/argocd-ansible-workshop/module-01-gitops-argocd-intro/examples/nginx-app

# Apply the updated application
kubectl apply -f argocd-application.yaml
```

### Step 5: Verify Application Status

Check if the error is resolved:

```bash
# Via CLI
argocd app get nginx-app

# Check sync status
argocd app sync nginx-app

# Via kubectl
kubectl get application nginx-app -n argocd
```

**Expected Output:**
- Health Status: Healthy or Progressing
- Sync Status: Synced or OutOfSync (but no error message)

### Step 6: Troubleshooting

**If you still see the error:**

1. **Verify the repository URL is correct:**
   ```bash
   # Check the URL in the application
   kubectl get application nginx-app -n argocd -o yaml | grep repoURL

   # Try accessing it manually
   git ls-remote https://github.com/fimedialab/argocd-ansible-workshop
   ```

2. **Check ArgoCD can access the repo:**
   ```bash
   # List repos and look for connection status
   argocd repo list

   # If it shows "CONNECTION FAILED", the credentials are wrong
   ```

3. **Re-add the repository with verbose output:**
   ```bash
   argocd repo add https://github.com/fimedialab/argocd-ansible-workshop --upsert
   ```

4. **Check ArgoCD repo-server logs:**
   ```bash
   kubectl logs -n argocd -l app.kubernetes.io/name=argocd-repo-server --tail=50
   ```

5. **Force refresh the application:**
   ```bash
   argocd app get nginx-app --hard-refresh
   ```

---

## Alternative: Use ArgoCD UI to Add Repository

If CLI isn't working, use the UI:

1. **Access ArgoCD UI**: https://localhost:8080
2. **Go to Settings** → **Repositories** → **Connect Repo**
3. **Fill in details:**
   - Repository URL: `https://github.com/fimedialab/argocd-ansible-workshop`
   - Username: (if private repo)
   - Password: (Personal Access Token if private repo)
4. **Click Connect**
5. **Verify connection** - should show green checkmark

---

## Quick Reference Commands

```bash
# List all repositories ArgoCD knows about
argocd repo list

# Add repository (public)
argocd repo add https://github.com/fimedialab/argocd-ansible-workshop

# Add repository (private with token)
argocd repo add https://github.com/username/repo \
  --username username \
  --password ghp_xxxxxxxxxxxx

# Remove repository
argocd repo rm https://github.com/username/repo

# Test repository connection
argocd repo get https://github.com/fimedialab/argocd-ansible-workshop

# Update application after fixing repo URL
kubectl apply -f module-01-gitops-argocd-intro/examples/nginx-app/argocd-application.yaml

# Force refresh application
argocd app get nginx-app --hard-refresh

# Sync application
argocd app sync nginx-app
```

---

## Complete Working Example

Here's the complete sequence that should work:

```bash
# 1. Update the application YAML with correct repo URL
cd ~/argocd-ansible-workshop/module-01-gitops-argocd-intro/examples/nginx-app
sed -i 's|YOUR_USERNAME|fimedialab|g' argocd-application.yaml

# Or manually edit
vi argocd-application.yaml
# Change: repoURL: https://github.com/fimedialab/argocd-ansible-workshop

# 2. Add repository to ArgoCD (for public repo)
argocd repo add https://github.com/fimedialab/argocd-ansible-workshop

# 3. Verify repository is added
argocd repo list

# 4. Apply the application
kubectl apply -f argocd-application.yaml

# 5. Check application status
argocd app get nginx-app

# 6. Sync if needed
argocd app sync nginx-app

# 7. Verify pods are running
kubectl get pods -l app=nginx
```

---

## Summary

The key steps that were missing:
1. ✅ Update `YOUR_USERNAME` in argocd-application.yaml
2. ✅ **Add the repository to ArgoCD** using `argocd repo add`
3. ✅ Apply the application
4. ✅ Verify and sync

This should resolve the "Repository not found" error!
