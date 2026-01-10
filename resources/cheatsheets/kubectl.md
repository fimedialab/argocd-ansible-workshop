# kubectl Cheat Sheet

Quick reference guide for kubectl commands commonly used in the workshop.

## Installation & Configuration

```bash
# Install kubectl (Linux)
curl -LO "https://dl.k8s.io/release/$(curl -L -s https://dl.k8s.io/release/stable.txt)/bin/linux/amd64/kubectl"
sudo install -o root -g root -m 0755 kubectl /usr/local/bin/kubectl

# Install kubectl (macOS)
brew install kubectl

# Check version
kubectl version --client

# Get cluster info
kubectl cluster-info

# View configuration
kubectl config view

# Get current context
kubectl config current-context

# List all contexts
kubectl config get-contexts

# Switch context
kubectl config use-context <context-name>

# Set default namespace
kubectl config set-context --current --namespace=<namespace>
```

## Basic Commands

### Get Resources

```bash
# Get pods
kubectl get pods
kubectl get po                           # Short form

# Get pods in all namespaces
kubectl get pods --all-namespaces
kubectl get pods -A                      # Short form

# Get pods in specific namespace
kubectl get pods -n argocd

# Get pods with more details
kubectl get pods -o wide

# Get pods and watch for changes
kubectl get pods -w
kubectl get pods --watch

# Get specific pod
kubectl get pod <pod-name>

# Get deployments
kubectl get deployments
kubectl get deploy                       # Short form

# Get services
kubectl get services
kubectl get svc                          # Short form

# Get all resources
kubectl get all

# Get all in specific namespace
kubectl get all -n argocd
```

### Describe Resources

```bash
# Describe pod
kubectl describe pod <pod-name>

# Describe deployment
kubectl describe deployment <deployment-name>

# Describe service
kubectl describe service <service-name>

# Describe node
kubectl describe node <node-name>

# Describe in specific namespace
kubectl describe pod <pod-name> -n argocd
```

### Create/Apply Resources

```bash
# Create resource from file
kubectl create -f <file.yaml>

# Apply resource from file (create or update)
kubectl apply -f <file.yaml>

# Apply all files in directory
kubectl apply -f <directory>/

# Apply from URL
kubectl apply -f https://example.com/manifest.yaml

# Create namespace
kubectl create namespace <namespace-name>

# Create deployment
kubectl create deployment <name> --image=<image>

# Delete resource
kubectl delete -f <file.yaml>

# Delete pod
kubectl delete pod <pod-name>

# Delete all pods with label
kubectl delete pods -l app=nginx

# Force delete pod
kubectl delete pod <pod-name> --force --grace-period=0
```

## Pods

```bash
# List pods
kubectl get pods

# List pods with labels
kubectl get pods --show-labels

# Filter pods by label
kubectl get pods -l app=nginx

# Get pod YAML
kubectl get pod <pod-name> -o yaml

# Get pod JSON
kubectl get pod <pod-name> -o json

# Get specific field
kubectl get pod <pod-name> -o jsonpath='{.spec.containers[0].image}'

# View pod logs
kubectl logs <pod-name>

# Follow logs
kubectl logs -f <pod-name>

# Logs from previous container (if crashed)
kubectl logs <pod-name> --previous

# Logs from specific container in pod
kubectl logs <pod-name> -c <container-name>

# Tail last N lines
kubectl logs <pod-name> --tail=50

# Execute command in pod
kubectl exec <pod-name> -- <command>

# Interactive shell in pod
kubectl exec -it <pod-name> -- /bin/bash
kubectl exec -it <pod-name> -- /bin/sh

# Copy files to/from pod
kubectl cp <pod-name>:/path/to/file /local/path
kubectl cp /local/path <pod-name>:/path/to/file

# Port forward to pod
kubectl port-forward <pod-name> 8080:80

# View pod events
kubectl get events --field-selector involvedObject.name=<pod-name>
```

## Deployments

```bash
# List deployments
kubectl get deployments

# Create deployment
kubectl create deployment nginx --image=nginx:1.25

# Scale deployment
kubectl scale deployment <name> --replicas=3

# Autoscale deployment
kubectl autoscale deployment <name> --min=2 --max=10 --cpu-percent=80

# Update image
kubectl set image deployment/<name> container-name=nginx:1.26

# Rollout status
kubectl rollout status deployment/<name>

# Rollout history
kubectl rollout history deployment/<name>

# Rollback deployment
kubectl rollout undo deployment/<name>

# Rollback to specific revision
kubectl rollout undo deployment/<name> --to-revision=2

# Restart deployment (rolling restart)
kubectl rollout restart deployment/<name>

# Pause rollout
kubectl rollout pause deployment/<name>

# Resume rollout
kubectl rollout resume deployment/<name>

# Edit deployment
kubectl edit deployment/<name>

# Delete deployment
kubectl delete deployment <name>
```

## Services

```bash
# List services
kubectl get services

# Describe service
kubectl describe service <service-name>

# Expose deployment as service
kubectl expose deployment <name> --port=80 --target-port=8080 --type=LoadBalancer

# Port forward to service
kubectl port-forward service/<service-name> 8080:80

# Get service endpoints
kubectl get endpoints <service-name>

# Delete service
kubectl delete service <service-name>
```

## Namespaces

```bash
# List namespaces
kubectl get namespaces
kubectl get ns                           # Short form

# Create namespace
kubectl create namespace <name>

# Delete namespace (deletes all resources in it!)
kubectl delete namespace <name>

# Set default namespace for current context
kubectl config set-context --current --namespace=<name>

# Get resources in all namespaces
kubectl get pods --all-namespaces
kubectl get pods -A
```

## ConfigMaps & Secrets

```bash
# List ConfigMaps
kubectl get configmaps
kubectl get cm                           # Short form

# Create ConfigMap from literal
kubectl create configmap <name> --from-literal=key=value

# Create ConfigMap from file
kubectl create configmap <name> --from-file=config.txt

# Get ConfigMap
kubectl get configmap <name> -o yaml

# Delete ConfigMap
kubectl delete configmap <name>

# List Secrets
kubectl get secrets

# Create Secret from literal
kubectl create secret generic <name> --from-literal=password=secret

# Create Secret from file
kubectl create secret generic <name> --from-file=ssh-key=~/.ssh/id_rsa

# Get Secret (base64 encoded)
kubectl get secret <name> -o yaml

# Decode Secret
kubectl get secret <name> -o jsonpath='{.data.password}' | base64 -d

# Delete Secret
kubectl delete secret <name>
```

## Labels & Selectors

```bash
# Show labels
kubectl get pods --show-labels

# Add label
kubectl label pod <pod-name> env=production

# Remove label (note the minus sign)
kubectl label pod <pod-name> env-

# Update label (overwrite)
kubectl label pod <pod-name> env=staging --overwrite

# Filter by label
kubectl get pods -l env=production
kubectl get pods -l 'env in (production,staging)'
kubectl get pods -l env!=development

# Filter by multiple labels
kubectl get pods -l app=nginx,env=production
```

## Node Operations

```bash
# List nodes
kubectl get nodes

# Describe node
kubectl describe node <node-name>

# Cordon node (mark as unschedulable)
kubectl cordon <node-name>

# Uncordon node
kubectl uncordon <node-name>

# Drain node (evict pods)
kubectl drain <node-name> --ignore-daemonsets

# Top nodes (requires metrics-server)
kubectl top nodes
```

## Resource Management

```bash
# Get resource usage (requires metrics-server)
kubectl top pods
kubectl top nodes

# Get pod resource requests and limits
kubectl describe pod <pod-name> | grep -A 5 "Requests"

# Get all resource types
kubectl api-resources

# Get API versions
kubectl api-versions

# Explain resource
kubectl explain pod
kubectl explain pod.spec.containers
```

## Troubleshooting

```bash
# Get pod status and events
kubectl describe pod <pod-name>

# Get logs
kubectl logs <pod-name>

# Get previous logs (for crashed containers)
kubectl logs <pod-name> --previous

# Get events
kubectl get events
kubectl get events --sort-by='.lastTimestamp'

# Get events for specific namespace
kubectl get events -n argocd

# Debug pod with ephemeral container (K8s 1.23+)
kubectl debug <pod-name> -it --image=busybox

# Check resource quotas
kubectl get resourcequota

# Check limit ranges
kubectl get limitrange

# Get cluster-wide events
kubectl get events --all-namespaces --sort-by='.lastTimestamp'
```

## Output Formats

```bash
# YAML output
kubectl get pod <pod-name> -o yaml

# JSON output
kubectl get pod <pod-name> -o json

# Wide output (more columns)
kubectl get pods -o wide

# Custom columns
kubectl get pods -o custom-columns=NAME:.metadata.name,STATUS:.status.phase

# JSONPath
kubectl get pods -o jsonpath='{.items[*].metadata.name}'

# Pretty print JSON
kubectl get pod <pod-name> -o json | jq .

# Get specific field
kubectl get pod <pod-name> -o jsonpath='{.spec.containers[0].image}'
```

## Context & Configuration

```bash
# View kubectl config
kubectl config view

# Get current context
kubectl config current-context

# List contexts
kubectl config get-contexts

# Use different context
kubectl config use-context <context-name>

# Set namespace for current context
kubectl config set-context --current --namespace=<namespace>

# Create new context
kubectl config set-context <context-name> --cluster=<cluster> --user=<user>

# Delete context
kubectl config delete-context <context-name>

# Rename context
kubectl config rename-context <old-name> <new-name>
```

## Useful Aliases

```bash
# Add to ~/.bashrc or ~/.zshrc
alias k='kubectl'
alias kg='kubectl get'
alias kd='kubectl describe'
alias kdel='kubectl delete'
alias kl='kubectl logs'
alias kex='kubectl exec -it'
alias kaf='kubectl apply -f'
alias kgp='kubectl get pods'
alias kgs='kubectl get svc'
alias kgd='kubectl get deployments'
alias kgn='kubectl get nodes'
alias kga='kubectl get all'
alias kgpa='kubectl get pods --all-namespaces'

# With namespace
alias kn='kubectl -n'
alias kga='kubectl get all -n argocd'
```

## Common Workflows

### Debug Failing Pod

```bash
# 1. Check pod status
kubectl get pod <pod-name>

# 2. Describe pod for events
kubectl describe pod <pod-name>

# 3. Check logs
kubectl logs <pod-name>

# 4. Check previous logs if crashed
kubectl logs <pod-name> --previous

# 5. Check events
kubectl get events --field-selector involvedObject.name=<pod-name>

# 6. Exec into pod if running
kubectl exec -it <pod-name> -- /bin/sh
```

### Deploy Application

```bash
# 1. Apply manifests
kubectl apply -f deployment.yaml
kubectl apply -f service.yaml

# 2. Watch rollout
kubectl rollout status deployment/<name>

# 3. Verify pods are running
kubectl get pods -l app=<app-name>

# 4. Test service
kubectl port-forward service/<service-name> 8080:80
curl localhost:8080
```

### Update Application

```bash
# 1. Edit deployment
kubectl edit deployment/<name>

# Or update image directly
kubectl set image deployment/<name> container-name=new-image:tag

# 2. Watch rollout
kubectl rollout status deployment/<name>

# 3. Check pods
kubectl get pods -l app=<app-name>

# 4. Rollback if needed
kubectl rollout undo deployment/<name>
```

## Tips & Best Practices

1. **Use `-n` for namespace** instead of switching contexts frequently
2. **Use `-w` to watch** resource changes in real-time
3. **Use `--dry-run=client -o yaml`** to generate YAML without creating resources
4. **Use labels** for better organization and filtering
5. **Always check events** when troubleshooting
6. **Use `describe` before `logs`** to get full picture
7. **Use port-forward** for quick testing of services
8. **Use aliases** to speed up your workflow

## Generate YAML Examples

```bash
# Generate deployment YAML without creating it
kubectl create deployment nginx --image=nginx --dry-run=client -o yaml

# Generate service YAML
kubectl create service clusterip my-service --tcp=80:80 --dry-run=client -o yaml

# Generate pod YAML
kubectl run nginx --image=nginx --dry-run=client -o yaml

# Output to file
kubectl create deployment nginx --image=nginx --dry-run=client -o yaml > deployment.yaml
```

## Resources

- [kubectl Documentation](https://kubernetes.io/docs/reference/kubectl/)
- [kubectl Cheat Sheet (Official)](https://kubernetes.io/docs/reference/kubectl/cheatsheet/)
- [kubectl Command Reference](https://kubernetes.io/docs/reference/generated/kubectl/kubectl-commands)
