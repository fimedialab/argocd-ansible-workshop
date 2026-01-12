# Quick Fix: Private Organization Repository Setup

## Your Issue: Private Organization Repository

Your repository `fimedialab/argocd-ansible-workshop` is **private** and requires authentication. ArgoCD needs credentials to access it.

## 🚀 Complete Solution (3 Steps)

### Step 1: Create a GitHub Personal Access Token

1. **Go to GitHub**: https://github.com/settings/tokens
2. **Click**: "Generate new token" → "Generate new token (classic)"
3. **Configure**:
   - **Note**: `ArgoCD Workshop Token`
   - **Expiration**: Choose duration (90 days recommended for workshop)
   - **Scopes**: Select `repo` (Full control of private repositories)
     - ✅ repo:status
     - ✅ repo_deployment
     - ✅ public_repo
     - ✅ repo:invite
     - ✅ security_events
4. **Click**: "Generate token"
5. **COPY THE TOKEN** immediately (you won't see it again!)

**If the organization uses SSO:**
- After creating the token, click "Configure SSO"
- Click "Authorize" next to the `fimedialab` organization

### Step 2: Add Repository to ArgoCD with Authentication

**Using the token you just created:**

```bash
# Add the private repository with authentication
argocd repo add https://github.com/fimedialab/argocd-ansible-workshop \
  --username your-github-username \
  --password YOUR_GITHUB_TOKEN_HERE

# Example:
# argocd repo add https://github.com/fimedialab/argocd-ansible-workshop \
#   --username johnsmith \
#   --password ghp_xxxxxxxxxxxxxxxxxxxx
```

**Verify it was added successfully:**
```bash
argocd repo list
```

You should see:
```
REPO                                                        TYPE  NAME  STATUS      MESSAGE
https://github.com/fimedialab/argocd-ansible-workshop      git         Successful
```

**If you see "CONNECTION FAILED":**
- Double-check your token is correct
- Ensure the token has `repo` scope
- If organization uses SSO, authorize the token for the organization

### Step 3: Apply the Updated Application

```bash
cd ~/argocd-ansible-workshop

# Apply the updated application configuration
kubectl apply -f module-01-gitops-argocd-intro/examples/nginx-app/argocd-application.yaml

# Force refresh and sync
argocd app get nginx-app --hard-refresh
argocd app sync nginx-app
```

### Step 4: Verify Everything Works

```bash
# Check application status
argocd app get nginx-app

# Should show:
# - Health Status: Healthy or Progressing
# - Sync Status: Synced
# - No errors about repository not found

# Check pods
kubectl get pods -l app=nginx

# Should show 2 nginx pods running
```

## 🎯 Alternative: Use ArgoCD UI

If CLI isn't working, use the UI:

1. **Access ArgoCD**: https://localhost:8080
2. **Go to**: Settings (gear icon) → Repositories
3. **Click**: "Connect Repo"
4. **Fill in**:
   - **Type**: git
   - **Project**: default
   - **Repository URL**: `https://github.com/fimedialab/argocd-ansible-workshop`
   - **Username**: Your GitHub username
   - **Password**: Your Personal Access Token
5. **Click**: "Connect"
6. **Verify**: Green checkmark appears

Then go to Applications and sync nginx-app.

## 🔒 Security Note

**Never commit your Personal Access Token to Git!**

The token is stored securely in ArgoCD's Kubernetes secrets. ArgoCD will use it automatically for all operations with this repository.

## ❓ Troubleshooting

### "Connection Failed" After Adding Repo

**Check:**
```bash
# View detailed error
kubectl logs -n argocd -l app.kubernetes.io/name=argocd-repo-server --tail=50 | grep -i error
```

**Common causes:**
- Token doesn't have `repo` scope
- Token expired
- Token not authorized for organization (SSO)
- Wrong username

### "Repository Not Found" Still Appears

**Fix:**
```bash
# Remove old repo entry
argocd repo rm https://github.com/fimedialab/argocd-ansible-workshop

# Add again with correct credentials
argocd repo add https://github.com/fimedialab/argocd-ansible-workshop \
  --username YOUR_USERNAME \
  --password YOUR_TOKEN

# Hard refresh the application
argocd app delete nginx-app
kubectl apply -f module-01-gitops-argocd-intro/examples/nginx-app/argocd-application.yaml
```

## ✅ Success Checklist

- [ ] Created GitHub Personal Access Token with `repo` scope
- [ ] Authorized token for `fimedialab` organization (if SSO enabled)
- [ ] Added repository to ArgoCD with credentials
- [ ] `argocd repo list` shows "Successful" status
- [ ] Updated argocd-application.yaml with correct URL
- [ ] Applied application manifest
- [ ] Application shows "Healthy" and "Synced"
- [ ] Pods are running

---

**Your repository is now accessible to ArgoCD!** 🎉
