# Module 1: GitOps Principles & ArgoCD Introduction - Lecture Notes

## Table of Contents
1. [Introduction to GitOps](#part-1-introduction-to-gitops)
2. [ArgoCD Architecture](#part-2-argocd-architecture)
3. [ArgoCD Installation](#part-3-argocd-installation)
4. [Working with ArgoCD](#part-4-working-with-argocd)
5. [Summary & Key Takeaways](#summary--key-takeaways)

---

## Part 1: Introduction to GitOps

### What is GitOps?

GitOps is a modern approach to continuous delivery that uses Git as the single source of truth for declarative infrastructure and applications. The term was coined by Weaveworks in 2017 and has since become a widely adopted practice in cloud-native environments.

**Core Concept:** Your Git repository describes the desired state of your system, and automated processes ensure that the actual state matches the desired state.

### The Four Principles of GitOps

According to the [OpenGitOps](https://opengitops.dev/) working group, GitOps is defined by four principles:

#### 1. Declarative
The entire system (infrastructure and applications) must be described declaratively.

**What does declarative mean?**
- You describe **what** you want, not **how** to achieve it
- Configuration is data, not scripts
- Kubernetes manifests are declarative (YAML/JSON describing desired state)

**Example:**
```yaml
# Declarative: "I want 3 nginx pods"
apiVersion: apps/v1
kind: Deployment
metadata:
  name: nginx
spec:
  replicas: 3  # What you want
  template:
    spec:
      containers:
      - name: nginx
        image: nginx:1.25
```

Compare to imperative:
```bash
# Imperative: "Create 3 pods by running these commands"
kubectl run nginx --image=nginx:1.25 --replicas=3
```

#### 2. Versioned and Immutable
The canonical desired system state is versioned in Git, providing a single source of truth.

**Benefits:**
- **Audit trail** - Every change is logged with who, what, when, why
- **Rollback** - Easy to revert to any previous state
- **Branching** - Test changes in feature branches before merging
- **Collaboration** - Multiple team members can contribute via pull requests

**Example Git Workflow:**
```bash
# Feature branch for new deployment
git checkout -b feature/increase-replicas

# Make change
vim deployment.yaml  # Change replicas: 3 to replicas: 5

# Commit with message
git commit -am "Increase nginx replicas to 5 for handling more traffic"

# Push and create PR
git push origin feature/increase-replicas
```

#### 3. Pulled Automatically
Software agents automatically pull the desired state declarations from the source (Git).

**Push vs Pull:**

**Traditional Push (CI/CD):**
```
Developer → Git → CI System → kubectl apply → Cluster
                    ↓
              Cluster credentials needed in CI
```

**GitOps Pull:**
```
Developer → Git
             ↓
        ArgoCD (in cluster) → Polls Git → Applies changes
```

**Pull Benefits:**
- No cluster credentials outside the cluster
- Better security (no external access needed)
- Automatic drift detection and correction
- Works even if Git is temporarily unavailable

#### 4. Continuously Reconciled
Software agents continuously observe actual system state and attempt to apply the desired state.

**Reconciliation Loop:**
1. Observe actual state in cluster
2. Compare with desired state in Git
3. If different, take action to reconcile
4. Repeat continuously (every N seconds)

**Example:**
- Desired state (Git): 5 replicas
- Actual state (Cluster): 3 replicas (someone manually scaled down)
- ArgoCD detects drift
- ArgoCD automatically scales back to 5 replicas (if self-heal enabled)

### Traditional CD vs GitOps

| Aspect | Traditional CI/CD | GitOps |
|--------|------------------|--------|
| **Deployment Model** | Push (CI pushes to cluster) | Pull (agent pulls from Git) |
| **Credentials** | In CI system | In cluster only |
| **Drift Detection** | Manual | Automatic |
| **Rollback** | Complex, often manual | Simple `git revert` |
| **Audit Trail** | CI logs | Git history |
| **Multi-cluster** | Complex credential management | Each cluster pulls from Git |
| **Security** | Cluster access from outside | No external access needed |

### Benefits of GitOps

#### 1. **Increased Productivity**
- Developers use familiar Git workflows
- Faster deployments through automation
- Easy environment replication

#### 2. **Enhanced Security**
- No cluster credentials outside cluster
- All changes tracked in Git
- Pull requests provide review process
- Easy compliance auditing

#### 3. **Improved Reliability**
- Automatic drift detection and correction
- Easy rollback to known-good states
- Reduced human error
- Infrastructure as code = testable

#### 4. **Better Collaboration**
- Git provides natural collaboration workflow
- Pull requests enable code review
- Clear change history
- Documentation in commits

### GitOps Use Cases

- **Application Deployment** - Deploy and update applications
- **Infrastructure Provisioning** - Manage Kubernetes clusters and cloud resources
- **Configuration Management** - Update ConfigMaps, Secrets, etc.
- **Disaster Recovery** - Quickly recreate entire environments from Git
- **Multi-cluster Management** - Same manifests across dev/staging/prod clusters

---

## Part 2: ArgoCD Architecture

### What is ArgoCD?

ArgoCD is a declarative, GitOps continuous delivery tool for Kubernetes. It's a CNCF graduated project (the highest maturity level) and one of the most popular GitOps tools available.

**Key Features:**
- Automated deployment of applications to Kubernetes
- Support for multiple config management tools (Helm, Kustomize, raw YAML)
- Web UI and CLI for management
- SSO integration
- RBAC for multi-tenancy
- Webhook integration
- Health assessment of applications
- Automatic or manual sync
- Rollback capabilities

### ArgoCD Core Components

ArgoCD consists of several components working together:

#### 1. API Server
**Purpose:** Exposes the ArgoCD API

**Responsibilities:**
- Serves the Web UI
- Handles CLI requests
- Manages application operations
- Handles Git webhook events
- Enforces RBAC policies

**Access Methods:**
- Web UI (HTTPS)
- CLI (gRPC)
- REST API
- Webhooks

#### 2. Repository Server
**Purpose:** Maintains a local cache of Git repositories

**Responsibilities:**
- Clones and updates Git repositories
- Generates Kubernetes manifests
- Caches repository content for performance
- Renders Helm charts
- Applies Kustomize overlays
- Executes custom config management plugins

**Optimization:**
- Reduces Git repository hits
- Faster manifest generation
- Supports multiple repositories

#### 3. Application Controller
**Purpose:** Monitors running applications and compares current state to desired state

**Responsibilities:**
- Watches for changes in Git repositories
- Compares live cluster state with desired Git state
- Detects OutOfSync applications
- Triggers sync operations (auto or manual)
- Monitors application health
- Executes sync hooks and waves
- Manages resource pruning

**Key Process:**
```
Every 3 minutes (default):
1. Fetch latest from Git (via Repo Server)
2. Query cluster for actual state
3. Compare states
4. Mark as Synced or OutOfSync
5. If auto-sync enabled and OutOfSync → trigger sync
6. Assess health of resources
```

#### 4. Redis
**Purpose:** Caching and temporary storage

**Responsibilities:**
- Cache Git repository data
- Store application manifests temporarily
- Session storage
- Performance optimization

#### 5. Dex (Optional)
**Purpose:** Identity service for Single Sign-On (SSO)

**Responsibilities:**
- OIDC/SAML integration
- Connect to external identity providers (GitHub, GitLab, Google, Okta, etc.)
- User authentication
- Group/team synchronization

### ArgoCD Architecture Diagram

```
┌─────────────────────────────────────────────────────────────┐
│                        Git Repository                        │
│  ┌──────────────┐  ┌──────────────┐  ┌──────────────┐      │
│  │ app1/        │  │ app2/        │  │ app3/        │      │
│  │ deployment   │  │ helm chart   │  │ kustomize    │      │
│  └──────────────┘  └──────────────┘  └──────────────┘      │
└─────────────────────────────────────────────────────────────┘
                            ▲
                            │ Pull (HTTPS/SSH)
                            │
┌───────────────────────────┼─────────────────────────────────┐
│                           │              ArgoCD             │
│                   ┌───────┴────────┐                        │
│                   │ Repo Server    │                        │
│                   │ - Clone Git    │                        │
│                   │ - Cache        │                        │
│                   │ - Render       │                        │
│                   └───────┬────────┘                        │
│                           │                                 │
│  ┌──────────────┐    ┌───┴──────────┐    ┌─────────────┐  │
│  │  API Server  │◄───┤ Application  │───►│   Redis     │  │
│  │  - Web UI    │    │  Controller  │    │  - Cache    │  │
│  │  - CLI       │    │ - Reconcile  │    └─────────────┘  │
│  │  - API       │    │ - Sync       │                      │
│  └──────┬───────┘    │ - Monitor    │                      │
│         │            └───────┬──────┘                      │
│         │                    │                             │
│    ┌────┴────┐              │                             │
│    │   Dex   │              │ Apply/Watch                 │
│    │  (SSO)  │              │                             │
│    └─────────┘              ▼                             │
└─────────────────────────────┼─────────────────────────────┘
                              │
                              ▼
                    ┌─────────────────┐
                    │ Kubernetes API  │
                    │                 │
                    │  ┌───┐  ┌───┐  │
                    │  │Pod│  │Svc│  │
                    │  └───┘  └───┘  │
                    └─────────────────┘
```

### How ArgoCD Works

**Complete Flow:**

1. **Developer Workflow**
   ```bash
   # Developer updates deployment
   vim deployment.yaml
   git commit -m "Update image to v2.0"
   git push origin main
   ```

2. **ArgoCD Detection**
   - Repository Server pulls latest from Git (polled every 3 min by default)
   - Application Controller compares Git state with cluster state
   - Detects drift: `Image: v1.0 (cluster) vs v2.0 (Git)`
   - Marks application as "OutOfSync"

3. **Sync Process** (if auto-sync enabled)
   - Controller generates sync plan
   - Applies changes to cluster via Kubernetes API
   - Monitors deployment progress
   - Assesses health (are pods running?)
   - Marks as "Synced" and "Healthy" when complete

4. **Continuous Monitoring**
   - Controller continuously monitors application
   - If someone manually changes cluster (e.g., scales replicas)
   - Detects drift and shows "OutOfSync"
   - If self-heal enabled, automatically reverts change

### ArgoCD Key Concepts

#### Application
A group of Kubernetes resources as defined in a Git repository.

**Application Spec:**
```yaml
apiVersion: argoproj.io/v1alpha1
kind: Application
metadata:
  name: my-app
  namespace: argocd
spec:
  # Source: Where is the desired state?
  source:
    repoURL: https://github.com/user/repo
    targetRevision: HEAD
    path: apps/my-app

  # Destination: Where to deploy?
  destination:
    server: https://kubernetes.default.svc
    namespace: production

  # Sync Policy: How to sync?
  syncPolicy:
    automated:
      prune: true      # Delete resources not in Git
      selfHeal: true   # Auto-sync if drift detected
```

#### Project
Logical grouping of applications with access controls.

**Use Cases:**
- Team isolation (team-a project, team-b project)
- Environment separation (dev project, prod project)
- Security boundaries (restrict what can be deployed where)

**Example:**
```yaml
apiVersion: argoproj.io/v1alpha1
kind: AppProject
metadata:
  name: production
spec:
  # What can be deployed
  sourceRepos:
    - https://github.com/myorg/*
  # Where it can be deployed
  destinations:
    - namespace: prod-*
      server: https://kubernetes.default.svc
  # What Kubernetes resources are allowed
  clusterResourceWhitelist:
    - group: ''
      kind: Namespace
```

#### Sync Status
Comparison between Git (desired state) and cluster (actual state).

**States:**
- **Synced** - Cluster matches Git exactly
- **OutOfSync** - Cluster differs from Git

**Common OutOfSync causes:**
- Git updated (new commit)
- Manual cluster changes (someone ran kubectl)
- Automatic scaling (HPA changed replicas)

#### Health Status
Condition of deployed Kubernetes resources.

**States:**
- **Healthy** - Resource is working correctly
- **Progressing** - Resource is being created/updated
- **Degraded** - Resource has issues
- **Suspended** - Resource is intentionally paused
- **Missing** - Resource should exist but doesn't
- **Unknown** - Cannot determine health

**Examples:**
- Deployment: Healthy if desired replicas = ready replicas
- Pod: Healthy if all containers running
- Service: Always healthy if exists
- Job: Healthy if completed successfully

#### Sync Waves
Control the order in which resources are applied.

**Use Case:** Ensure database is ready before deploying application.

**Example:**
```yaml
metadata:
  annotations:
    argocd.argoproj.io/sync-wave: "1"  # Deploy first
---
metadata:
  annotations:
    argocd.argoproj.io/sync-wave: "2"  # Deploy second
```

#### Sync Hooks
Run specific actions before/during/after sync.

**Types:**
- **PreSync** - Before sync (e.g., database backup)
- **Sync** - During sync (normal resources)
- **PostSync** - After sync (e.g., run tests, send notification)
- **SyncFail** - If sync fails

---

## Part 3: ArgoCD Installation

### Installation Methods

#### 1. Standard Installation (Non-HA)
For development, testing, and small deployments.

```bash
kubectl create namespace argocd
kubectl apply -n argocd -f https://raw.githubusercontent.com/argoproj/argo-cd/stable/manifests/install.yaml
```

**What gets installed:**
- All ArgoCD components
- Single replica of each (not HA)
- Default configuration

#### 2. High Availability Installation
For production environments requiring HA.

```bash
kubectl create namespace argocd
kubectl apply -n argocd -f https://raw.githubusercontent.com/argoproj/argo-cd/stable/manifests/ha/install.yaml
```

**Differences from standard:**
- Multiple replicas of API server and repo server
- Redis in HA mode
- Higher resource requirements

#### 3. Helm Chart Installation
For custom configurations and easier management.

```bash
helm repo add argo https://argoproj.github.io/argo-helm
helm install argocd argo/argo-cd -n argocd --create-namespace
```

### Accessing ArgoCD

#### Web UI Access

**Method 1: Port Forward (Development)**
```bash
kubectl port-forward svc/argocd-server -n argocd 8080:443
# Access: https://localhost:8080
```

**Method 2: Load Balancer (Cloud)**
```bash
kubectl patch svc argocd-server -n argocd -p '{"spec": {"type": "LoadBalancer"}}'
```

**Method 3: Ingress (Production)**
```yaml
apiVersion: networking.k8s.io/v1
kind: Ingress
metadata:
  name: argocd-ingress
  namespace: argocd
spec:
  rules:
  - host: argocd.example.com
    http:
      paths:
      - path: /
        pathType: Prefix
        backend:
          service:
            name: argocd-server
            port:
              number: 80
```

#### Initial Admin Password

```bash
# Get initial password
kubectl -n argocd get secret argocd-initial-admin-secret -o jsonpath="{.data.password}" | base64 -d

# Login to UI
# Username: admin
# Password: <from above command>
```

**Security Best Practice:** Change the admin password after first login!

```bash
argocd account update-password
```

### ArgoCD CLI Installation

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

**Login via CLI:**
```bash
argocd login localhost:8080 --insecure
# Enter username: admin
# Enter password: <admin-password>
```

---

## Part 4: Working with ArgoCD

### Creating Applications

#### Via Web UI

1. Click "New App"
2. Fill in details:
   - **Application Name:** my-app
   - **Project:** default
   - **Sync Policy:** Automatic (or Manual)
   - **Repository URL:** https://github.com/user/repo
   - **Revision:** HEAD (or specific branch/tag)
   - **Path:** path/to/manifests
   - **Cluster:** https://kubernetes.default.svc
   - **Namespace:** target-namespace
3. Click "Create"

#### Via CLI

```bash
argocd app create my-app \
  --repo https://github.com/user/repo \
  --path path/to/manifests \
  --dest-server https://kubernetes.default.svc \
  --dest-namespace default \
  --sync-policy automated
```

#### Via YAML (GitOps way!)

```yaml
# Save as application.yaml
apiVersion: argoproj.io/v1alpha1
kind: Application
metadata:
  name: my-app
  namespace: argocd
spec:
  project: default
  source:
    repoURL: https://github.com/user/repo
    targetRevision: HEAD
    path: path/to/manifests
  destination:
    server: https://kubernetes.default.svc
    namespace: default
  syncPolicy:
    automated:
      prune: true
      selfHeal: true
```

```bash
kubectl apply -f application.yaml
```

### Sync Policies

#### Manual Sync
Application requires manual approval to sync.

```yaml
spec:
  syncPolicy: {}  # Empty = manual
```

#### Automated Sync
ArgoCD automatically syncs when Git changes.

```yaml
spec:
  syncPolicy:
    automated: {}
```

#### Automated with Prune
Auto-sync + delete resources removed from Git.

```yaml
spec:
  syncPolicy:
    automated:
      prune: true
```

#### Automated with Self-Heal
Auto-sync + revert manual changes.

```yaml
spec:
  syncPolicy:
    automated:
      selfHeal: true
```

### Managing Applications

```bash
# List all applications
argocd app list

# Get application details
argocd app get my-app

# Show differences
argocd app diff my-app

# Sync application
argocd app sync my-app

# Sync and wait
argocd app sync my-app --wait

# Rollback (sync to previous Git commit)
argocd app rollback my-app <history-id>

# Delete application
argocd app delete my-app
```

---

## Summary & Key Takeaways

### GitOps Principles Recap

1. **Declarative** - Describe what you want (YAML)
2. **Versioned** - Git is single source of truth
3. **Pulled** - Agents pull from Git (don't push to cluster)
4. **Reconciled** - Continuously sync Git → Cluster

### ArgoCD Benefits

- ✅ Automated deployments from Git
- ✅ Drift detection and correction
- ✅ Easy rollbacks (just Git revert)
- ✅ Better security (no external cluster access)
- ✅ Audit trail (Git history)
- ✅ Multi-cluster management
- ✅ Support for Helm, Kustomize, raw YAML

### Critical Concepts

- **Application** = Kubernetes resources from Git repo
- **Sync Status** = Git vs Cluster comparison
- **Health Status** = Are resources working?
- **Auto-sync** = Automatic deployment on Git change
- **Self-heal** = Automatic revert of manual changes
- **Prune** = Delete resources removed from Git

### Best Practices

1. **Use Git for everything** - All changes via Git, not kubectl
2. **Enable auto-sync for dev** - Fast feedback
3. **Use manual sync for prod** - Control over deployments
4. **Implement App of Apps** - Manage apps with apps
5. **Use Projects** - Isolate teams and environments
6. **Enable notifications** - Know when syncs happen
7. **Regular backups** - Export Application YAML

### Common Pitfalls to Avoid

❌ Making manual changes with kubectl (defeats GitOps)
❌ Storing credentials in Git (use sealed secrets)
❌ Not using Projects (poor isolation)
❌ Ignoring sync waves (deployment order issues)
❌ Not monitoring ArgoCD itself
❌ Using default admin password

### Next Steps

You now understand GitOps and ArgoCD fundamentals! Next:

1. **Practice** - Complete the hands-on labs
2. **Experiment** - Try different sync policies
3. **Module 2** - Learn Helm and Kustomize patterns
4. **Module 3** - Advanced patterns (App of Apps, ApplicationSets)

---

## Quiz Questions

Test your understanding:

1. What are the four principles of GitOps?
2. Which ArgoCD component is responsible for pulling from Git repositories?
3. What's the difference between "Synced" and "Healthy"?
4. What happens when you enable self-heal?
5. Why is GitOps more secure than traditional push-based CD?

**Answers:**
1. Declarative, Versioned, Pulled, Reconciled
2. Repository Server (pulls) and Application Controller (monitors)
3. Synced = cluster matches Git; Healthy = resources are working correctly
4. ArgoCD automatically reverts any manual changes made to the cluster
5. No cluster credentials outside cluster, all changes audited in Git, pull model prevents unauthorized access

---

**Ready for hands-on practice?** Continue to [Lab Guide](lab-guide.md)!
