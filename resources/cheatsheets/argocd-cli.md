# ArgoCD CLI Cheat Sheet

Quick reference guide for ArgoCD CLI commands.

## Installation

```bash
# macOS
brew install argocd

# Linux
curl -sSL -o argocd-linux-amd64 https://github.com/argoproj/argo-cd/releases/latest/download/argocd-linux-amd64
sudo install -m 555 argocd-linux-amd64 /usr/local/bin/argocd
rm argocd-linux-amd64

# Windows (PowerShell)
# Download from https://github.com/argoproj/argo-cd/releases/latest
```

## Login & Authentication

```bash
# Login to ArgoCD server
argocd login <server-address> --insecure

# Login with username and password
argocd login localhost:8080 --username admin --password <password> --insecure

# Logout
argocd logout <server-address>

# Get current context
argocd context

# List contexts
argocd context --list
```

## Application Management

### Create Applications

```bash
# Create application from Git repo
argocd app create <app-name> \
  --repo https://github.com/user/repo \
  --path path/to/manifests \
  --dest-server https://kubernetes.default.svc \
  --dest-namespace default

# Create with auto-sync
argocd app create <app-name> \
  --repo https://github.com/user/repo \
  --path path/to/manifests \
  --dest-server https://kubernetes.default.svc \
  --dest-namespace default \
  --sync-policy automated

# Create from Helm chart
argocd app create <app-name> \
  --repo https://github.com/user/repo \
  --path charts/my-chart \
  --helm-set key=value \
  --dest-server https://kubernetes.default.svc \
  --dest-namespace default

# Create with specific revision
argocd app create <app-name> \
  --repo https://github.com/user/repo \
  --path path/to/manifests \
  --revision v1.0.0 \
  --dest-server https://kubernetes.default.svc \
  --dest-namespace default
```

### List Applications

```bash
# List all applications
argocd app list

# List applications in specific project
argocd app list --project myproject

# List with output format
argocd app list -o wide
argocd app list -o json
argocd app list -o yaml

# List applications by selector
argocd app list --selector env=prod
```

### Get Application Info

```bash
# Get application details
argocd app get <app-name>

# Get with refresh (check Git for updates)
argocd app get <app-name> --refresh

# Hard refresh (clear cache)
argocd app get <app-name> --hard-refresh

# Show manifests
argocd app manifests <app-name>

# Show diff between Git and cluster
argocd app diff <app-name>

# Show specific resource
argocd app resources <app-name>
```

### Sync Operations

```bash
# Sync application
argocd app sync <app-name>

# Sync with prune (delete resources not in Git)
argocd app sync <app-name> --prune

# Sync specific resource
argocd app sync <app-name> --resource Deployment:my-deployment

# Dry run (preview what will happen)
argocd app sync <app-name> --dry-run

# Sync and wait for completion
argocd app sync <app-name> --wait

# Force sync (override stuck state)
argocd app sync <app-name> --force

# Sync all applications
argocd app sync --all
```

### Application History & Rollback

```bash
# View sync history
argocd app history <app-name>

# Rollback to specific revision
argocd app rollback <app-name> <history-id>

# Rollback to previous revision
argocd app rollback <app-name>
```

### Delete Applications

```bash
# Delete application (keeps resources in cluster)
argocd app delete <app-name>

# Delete application and cluster resources
argocd app delete <app-name> --cascade

# Delete without confirmation
argocd app delete <app-name> --yes

# Delete and wait
argocd app delete <app-name> --wait
```

### Application Operations

```bash
# Set auto-sync
argocd app set <app-name> --sync-policy automated

# Disable auto-sync
argocd app set <app-name> --sync-policy none

# Enable self-heal
argocd app set <app-name> --self-heal

# Enable prune
argocd app set <app-name> --auto-prune

# Update source path
argocd app set <app-name> --path new/path

# Update revision
argocd app set <app-name> --revision v2.0.0

# Update repository
argocd app set <app-name> --repo https://github.com/user/new-repo

# Add/update parameter
argocd app set <app-name> -p key=value
```

### Wait for Application

```bash
# Wait for application to be synced
argocd app wait <app-name>

# Wait for application to be healthy
argocd app wait <app-name> --health

# Wait with timeout
argocd app wait <app-name> --timeout 300
```

### Logs

```bash
# View application logs
argocd app logs <app-name>

# Follow logs
argocd app logs <app-name> --follow

# Logs for specific resource
argocd app logs <app-name> --kind Deployment --name my-deployment

# Tail last N lines
argocd app logs <app-name> --tail 50
```

## Project Management

```bash
# List projects
argocd proj list

# Create project
argocd proj create <project-name>

# Get project details
argocd proj get <project-name>

# Delete project
argocd proj delete <project-name>

# Add source repository to project
argocd proj add-source <project-name> https://github.com/user/repo

# Add destination to project
argocd proj add-destination <project-name> https://kubernetes.default.svc default

# Remove source from project
argocd proj remove-source <project-name> https://github.com/user/repo
```

## Repository Management

```bash
# List repositories
argocd repo list

# Add repository
argocd repo add https://github.com/user/repo

# Add repository with credentials
argocd repo add https://github.com/user/repo --username user --password pass

# Add repository with SSH key
argocd repo add git@github.com:user/repo.git --ssh-private-key-path ~/.ssh/id_rsa

# Remove repository
argocd repo rm https://github.com/user/repo
```

## Cluster Management

```bash
# List clusters
argocd cluster list

# Add cluster
argocd cluster add <context-name>

# Get cluster info
argocd cluster get https://kubernetes.default.svc

# Remove cluster
argocd cluster rm https://kubernetes.default.svc
```

## Account Management

```bash
# Update password
argocd account update-password

# List users
argocd account list

# Get user info
argocd account get --account <username>

# Generate auth token
argocd account generate-token
```

## Version & System

```bash
# Get ArgoCD version
argocd version

# Get only client version
argocd version --client

# Get only server version
argocd version --server --short
```

## Useful Flags

### Global Flags

```bash
--server <address>           # ArgoCD server address
--auth-token <token>         # Authentication token
--insecure                   # Skip TLS verification
--grpc-web                   # Use gRPC web protocol
--plaintext                  # Use plaintext (no TLS)
--port-forward               # Connect via kubectl port-forward
--port-forward-namespace     # Namespace for port-forward
--config <path>              # Path to config file
--help                       # Help for any command
```

### Output Flags

```bash
-o wide                      # Wide output
-o json                      # JSON output
-o yaml                      # YAML output
--show-params                # Show parameters
--show-operation             # Show sync operation
```

## Common Workflows

### Deploy New Application

```bash
# 1. Create application
argocd app create my-app \
  --repo https://github.com/user/repo \
  --path apps/my-app \
  --dest-server https://kubernetes.default.svc \
  --dest-namespace production \
  --sync-policy automated

# 2. Verify it's synced
argocd app get my-app

# 3. Watch it sync
argocd app wait my-app --health
```

### Update Application

```bash
# 1. Make changes in Git repo
git commit -am "Update image version"
git push

# 2. Force ArgoCD to check for changes
argocd app get my-app --refresh

# 3. Manually sync if not auto-sync
argocd app sync my-app

# 4. Watch sync progress
argocd app wait my-app --health
```

### Troubleshoot Application

```bash
# 1. Get application status
argocd app get my-app

# 2. Check differences
argocd app diff my-app

# 3. View logs
argocd app logs my-app --tail 100

# 4. Describe resources
kubectl describe deployment my-deployment -n production

# 5. Force sync if needed
argocd app sync my-app --force
```

### Rollback Application

```bash
# 1. View history
argocd app history my-app

# 2. Rollback to specific version
argocd app rollback my-app 5

# 3. Verify rollback
argocd app get my-app
```

## Tips & Best Practices

1. **Use `--refresh`** when checking app status to get latest Git state
2. **Use `--dry-run`** before syncing to preview changes
3. **Use `--prune`** carefully - it will delete resources
4. **Use Projects** to organize applications by team or environment
5. **Enable auto-sync** for dev environments, manual for production
6. **Use `--wait`** in scripts to ensure sync completion
7. **Use `--cascade=false`** when deleting apps to keep cluster resources
8. **Use port-forward** for local development: `argocd login localhost:8080 --insecure`

## Environment Variables

```bash
# ArgoCD server address
export ARGOCD_SERVER=argocd.example.com

# Authentication token
export ARGOCD_AUTH_TOKEN=<token>

# Skip TLS verification
export ARGOCD_OPTS='--insecure'
```

## Useful Aliases

```bash
# Add to ~/.bashrc or ~/.zshrc
alias ac='argocd'
alias acl='argocd app list'
alias acg='argocd app get'
alias acs='argocd app sync'
alias acd='argocd app diff'
alias acr='argocd app refresh'
```

## Resources

- [ArgoCD Documentation](https://argo-cd.readthedocs.io/)
- [ArgoCD CLI Reference](https://argo-cd.readthedocs.io/en/stable/user-guide/commands/argocd/)
- [ArgoCD GitHub](https://github.com/argoproj/argo-cd)
