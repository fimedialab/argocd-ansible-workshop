# Final Project Requirements

## Overview

This document outlines the detailed requirements for the workshop capstone project.

## Mandatory Requirements

### 1. Infrastructure (25 points)

**Kubernetes Cluster:**
- [ ] Multi-node cluster (minimum 1 control-plane + 1 worker) OR single-node with proper resource allocation
- [ ] Provisioned using Ansible playbook
- [ ] Cluster accessible via kubectl
- [ ] Storage class configured
- [ ] Ingress controller installed (nginx, traefik, or similar)

**Documentation:**
- [ ] Ansible playbook for cluster provisioning
- [ ] Instructions to recreate cluster
- [ ] Network architecture diagram

### 2. ArgoCD Setup (20 points)

**ArgoCD Installation:**
- [ ] Installed via Ansible playbook
- [ ] Accessible via UI
- [ ] CLI configured
- [ ] Admin password properly managed

**Configuration:**
- [ ] At least 2 AppProjects configured
- [ ] RBAC policies implemented
- [ ] Repository connections configured
- [ ] Notifications set up (Slack, email, or webhook)

**Documentation:**
- [ ] Installation procedure
- [ ] Access instructions
- [ ] RBAC policy explanation

### 3. GitOps Workflow (25 points)

**App of Apps Pattern:**
- [ ] Bootstrap application configured
- [ ] Manages other applications via GitOps

**Multi-Environment:**
- [ ] At least 2 environments (dev/prod or dev/staging/prod)
- [ ] Environment-specific configurations
- [ ] Clear separation of concerns

**Git Repository Structure:**
- [ ] Well-organized repository
- [ ] Clear directory structure
- [ ] README files in each directory
- [ ] `.gitignore` properly configured

**Documentation:**
- [ ] Repository structure explained
- [ ] Environment promotion workflow
- [ ] Branching strategy documented

### 4. Applications (20 points)

**Minimum 3 Applications:**
- [ ] Application 1: Deployed using raw YAML or Helm
- [ ] Application 2: Deployed using Kustomize
- [ ] Application 3: Deployed using Helm with multiple value files

**Requirements:**
- [ ] All applications managed by ArgoCD
- [ ] At least one application per environment
- [ ] Health checks configured
- [ ] Resource limits set
- [ ] Services exposed appropriately

**Advanced (bonus):**
- [ ] Progressive delivery (canary or blue-green) implemented for one app
- [ ] Multi-tier application (frontend + backend + database)

**Documentation:**
- [ ] Application descriptions
- [ ] Deployment instructions
- [ ] Access/testing procedures

### 5. Security & Operations (10 points)

**Secret Management:**
- [ ] Secrets not stored in plain text in Git
- [ ] Using Sealed Secrets, External Secrets Operator, or Vault
- [ ] Clear documentation of secret management strategy

**Backup & Recovery:**
- [ ] ArgoCD backup procedure documented
- [ ] Application backup strategy defined
- [ ] Recovery tested (or procedure documented)

**Monitoring (optional but recommended):**
- [ ] Basic monitoring setup (Prometheus/Grafana)
- [ ] ArgoCD metrics exposed
- [ ] Application health monitoring

**Documentation:**
- [ ] Security considerations documented
- [ ] Backup/restore runbook
- [ ] Incident response procedures

## Bonus Requirements (Extra Credit)

### CI/CD Integration (+10 points)
- [ ] CI pipeline for building images (GitHub Actions, GitLab CI, etc.)
- [ ] Automated image tag updates in Git
- [ ] Complete workflow from code commit to deployment

### Advanced Patterns (+5 points each)
- [ ] ApplicationSets for managing multiple clusters/environments
- [ ] Argo Rollouts for progressive delivery
- [ ] Service Mesh integration (Istio, Linkerd)
- [ ] Custom health checks and sync waves

### Infrastructure as Code (+5 points)
- [ ] Terraform or Pulumi for cloud infrastructure
- [ ] Integration with Ansible workflow

## Documentation Requirements

### Architecture Documentation
- [ ] High-level architecture diagram
- [ ] Component interaction diagram
- [ ] Network topology
- [ ] Data flow diagrams

### Operational Documentation
- [ ] Setup guide (step-by-step to recreate everything)
- [ ] Runbooks for common operations
- [ ] Troubleshooting guide
- [ ] Maintenance procedures

### Code Documentation
- [ ] README.md in root repository
- [ ] Comments in Ansible playbooks
- [ ] Comments in complex YAML manifests
- [ ] Variables documented

### User Documentation (if applicable)
- [ ] How to access applications
- [ ] How to deploy new applications
- [ ] How to promote between environments

## Evaluation Rubric

### Functionality (40 points total)
- Infrastructure works correctly (10 points)
- ArgoCD properly configured (10 points)
- GitOps workflow functional (10 points)
- Applications deployed and accessible (10 points)

### Best Practices (30 points total)
- Follows GitOps principles (10 points)
- Proper use of Ansible roles and structure (10 points)
- Security best practices (5 points)
- Resource management (5 points)

### Documentation (20 points total)
- Architecture documentation (5 points)
- Operational documentation (5 points)
- Code documentation (5 points)
- Clarity and completeness (5 points)

### Creativity & Innovation (10 points total)
- Innovative solutions (5 points)
- Going beyond requirements (5 points)

**Total: 100 points + bonus**

## Submission Checklist

Before considering your project complete, verify:

- [ ] All mandatory requirements met
- [ ] All components tested and working
- [ ] Documentation complete and clear
- [ ] Git repository clean and organized
- [ ] README.md provides clear overview
- [ ] Can recreate entire setup from scratch using documentation
- [ ] No secrets committed to Git
- [ ] All scripts are executable and work

## Example Project Structure

```
my-gitops-platform/
├── README.md
├── docs/
│   ├── architecture.md
│   ├── setup-guide.md
│   ├── runbooks/
│   └── troubleshooting.md
├── ansible/
│   ├── inventory/
│   ├── playbooks/
│   │   ├── provision-cluster.yaml
│   │   ├── install-argocd.yaml
│   │   └── bootstrap-gitops.yaml
│   └── roles/
├── gitops-repo/
│   ├── bootstrap/
│   │   └── root-app.yaml
│   ├── projects/
│   ├── applications/
│   │   ├── dev/
│   │   ├── staging/
│   │   └── prod/
│   └── charts/
└── apps/
    ├── app1/
    ├── app2/
    └── app3/
```

## Timeline Suggestions

**Week 1:**
- Days 1-2: Planning, design, repository setup
- Days 3-4: Infrastructure provisioning with Ansible
- Days 5-6: ArgoCD installation and configuration
- Day 7: Initial application deployments

**Week 2:**
- Days 1-2: Complete all application deployments
- Days 3-4: Implement security and monitoring
- Days 5-6: Documentation
- Day 7: Final testing and polish

## Getting Help

- Review all module content
- Check troubleshooting guide
- Test each component independently
- Use version control to track changes
- Document as you build

## Success Metrics

Your project is successful if:

1. ✅ Someone can clone your repository and recreate your entire setup
2. ✅ Applications are deployed and accessible
3. ✅ Changes to Git trigger automatic syncs
4. ✅ All security considerations are addressed
5. ✅ Documentation is clear and complete

---

**Good luck!** This is your opportunity to demonstrate mastery of GitOps and infrastructure automation!
