# Workshop Outline

## Complete Learning Path: ArgoCD & Ansible Workshop

This comprehensive workshop takes you from GitOps fundamentals to advanced infrastructure automation, combining ArgoCD for application deployment with Ansible for infrastructure management.

**Total Duration:** 3-4 weeks (25-35 hours)
**Format:** Self-paced with hands-on labs
**Difficulty:** Beginner to Intermediate

---

## Module 1: GitOps Principles & ArgoCD Introduction

**Duration:** 2-3 hours
**Prerequisites:** Basic Kubernetes knowledge, Git basics

### Learning Objectives
- Understand GitOps principles and benefits
- Learn ArgoCD architecture and components
- Install and configure ArgoCD
- Deploy first application using GitOps workflow

### Topics Covered
- What is GitOps? Four core principles
- Traditional CD vs GitOps comparison
- ArgoCD architecture (API Server, Repo Server, Controller)
- Key concepts: Applications, Projects, Sync, Health
- Installation methods and best practices
- UI and CLI usage

### Hands-On Labs
1. Set up local Kubernetes cluster with kind
2. Install ArgoCD in cluster
3. Deploy sample nginx application
4. Modify application via Git and observe auto-sync
5. Explore sync policies and health checks

### Deliverables
- Running ArgoCD installation
- First GitOps-managed application
- Understanding of GitOps workflow

---

## Module 2: Deployment Patterns with ArgoCD

**Duration:** 3-4 hours
**Prerequisites:** Module 1 completed

### Learning Objectives
- Master different deployment patterns
- Work with raw YAML, Helm, and Kustomize
- Understand when to use each pattern
- Manage environment-specific configurations

### Topics Covered
- **Raw YAML Deployments**
  - Simple, direct deployment
  - Directory structure organization
  - Use cases and limitations

- **Helm Charts**
  - Chart structure and templates
  - Values files for environments
  - Chart dependencies
  - ArgoCD Helm integration

- **Kustomize**
  - Base and overlays pattern
  - Patches and transformers
  - Environment-specific customization
  - ArgoCD Kustomize integration

### Hands-On Labs
1. Deploy application using raw YAML
2. Create Helm chart with multiple value files
3. Build Kustomize base and overlays for dev/prod
4. Compare and contrast all three approaches
5. Implement environment promotion workflow

### Deliverables
- Applications deployed using all three patterns
- Multi-environment setup (dev, staging, prod)
- Understanding of pattern selection criteria

---

## Module 3: Advanced ArgoCD Patterns

**Duration:** 3-4 hours
**Prerequisites:** Module 2 completed

### Learning Objectives
- Implement App of Apps pattern
- Use ApplicationSets for multi-cluster/multi-tenant
- Configure RBAC and Projects
- Manage secrets securely

### Topics Covered
- **App of Apps Pattern**
  - Bootstrap pattern
  - Managing multiple applications
  - Directory structure
  - Dependency management

- **ApplicationSets**
  - List generator
  - Git directory generator
  - Cluster generator
  - Matrix generator
  - Multi-cluster deployments

- **Security & RBAC**
  - AppProjects for isolation
  - RBAC policies
  - SSO integration
  - Secret management strategies

### Hands-On Labs
1. Create App of Apps structure
2. Deploy multiple apps via ApplicationSet
3. Configure AppProject with restrictions
4. Implement RBAC for team isolation
5. Integrate external secret manager

### Deliverables
- App of Apps implementation
- ApplicationSet managing multiple environments
- Secured, multi-tenant ArgoCD setup

---

## Module 4: ArgoCD in Production

**Duration:** 3-4 hours
**Prerequisites:** Module 3 completed

### Learning Objectives
- Implement progressive delivery strategies
- Integrate ArgoCD with CI/CD pipelines
- Configure notifications and monitoring
- Understand disaster recovery

### Topics Covered
- **Progressive Delivery**
  - Argo Rollouts introduction
  - Canary deployments
  - Blue-green deployments
  - Analysis and automated rollback

- **CI/CD Integration**
  - GitHub Actions integration
  - GitLab CI integration
  - Image updater patterns
  - Automated sync triggers

- **Observability**
  - Metrics and monitoring
  - Notifications (Slack, email)
  - Audit logs
  - Troubleshooting techniques

### Hands-On Labs
1. Implement canary deployment with Argo Rollouts
2. Set up GitHub Actions to update image tags
3. Configure Slack notifications
4. Create backup and restore procedures
5. Perform troubleshooting exercise

### Deliverables
- Production-ready ArgoCD setup
- Automated deployment pipeline
- Monitoring and alerting configured

---

## Module 5: Ansible Fundamentals

**Duration:** 3-4 hours
**Prerequisites:** Basic Linux knowledge

### Learning Objectives
- Understand Ansible architecture
- Write playbooks for automation
- Manage inventory and variables
- Use modules effectively

### Topics Covered
- Ansible architecture (control node, managed nodes)
- Inventory formats (INI, YAML)
- Playbook structure and syntax
- Variables (group_vars, host_vars, facts)
- Common modules (apt, yum, service, user, file, template)
- Conditionals and loops
- Handlers and notifications

### Hands-On Labs
1. Set up Ansible control node
2. Create inventory for test servers
3. Write playbook to install packages
4. Manage users and groups
5. Deploy and configure services
6. Use templates for configuration files

### Deliverables
- Configured Ansible environment
- Collection of reusable playbooks
- Understanding of Ansible fundamentals

---

## Module 6: Ansible Roles & Best Practices

**Duration:** 3-4 hours
**Prerequisites:** Module 5 completed

### Learning Objectives
- Create reusable Ansible roles
- Follow best practices and conventions
- Use Ansible Galaxy
- Test roles effectively

### Topics Covered
- Role structure and organization
- Role defaults vs variables
- Dependencies and meta
- Ansible Galaxy usage
- Testing with Molecule
- Idempotency principles
- Error handling and debugging
- Ansible Vault for secrets

### Hands-On Labs
1. Create webserver role
2. Use role defaults and variables
3. Install role from Ansible Galaxy
4. Implement role dependencies
5. Secure sensitive data with Vault
6. Test role with Molecule

### Deliverables
- Production-ready Ansible roles
- Encrypted secrets with Vault
- Tested and documented roles

---

## Module 7: Infrastructure Automation with Ansible

**Duration:** 3-4 hours
**Prerequisites:** Module 6 completed

### Learning Objectives
- Automate server provisioning
- Deploy complete application stacks
- Implement security hardening
- Manage configuration drift

### Topics Covered
- Server provisioning automation
- Application deployment patterns
- Security hardening (CIS benchmarks)
- Compliance automation
- Configuration management at scale
- Dynamic inventory
- Ansible Tower/AWX introduction

### Hands-On Labs
1. Provision and configure web servers
2. Deploy multi-tier application
3. Implement security hardening playbook
4. Set up monitoring agents
5. Create dynamic inventory for cloud
6. Use tags for selective execution

### Deliverables
- Automated infrastructure provisioning
- Hardened server configurations
- Complete application stack deployment

---

## Module 8: Ansible + ArgoCD Integration

**Duration:** 4-5 hours
**Prerequisites:** All previous modules

### Learning Objectives
- Use Ansible to provision Kubernetes clusters
- Automate ArgoCD installation with Ansible
- Bootstrap GitOps workflow
- Create end-to-end automation

### Topics Covered
- Kubernetes cluster provisioning with Ansible
- ArgoCD installation automation
- GitOps repository structure
- Application onboarding automation
- Infrastructure as Code best practices
- Complete workflow: infra → cluster → apps

### Hands-On Labs
1. Write Ansible playbook to provision K8s cluster
2. Automate ArgoCD installation
3. Bootstrap initial applications
4. Create onboarding playbook for new apps
5. Implement complete CI/CD workflow
6. Document the entire process

### Deliverables
- Fully automated infrastructure and app deployment
- End-to-end GitOps workflow
- Documentation and runbooks

---

## Final Project: Production-Grade GitOps Platform

**Duration:** 5-8 hours
**Prerequisites:** All modules completed

### Project Overview
Build a complete, production-ready GitOps platform that combines everything learned.

### Requirements
1. **Infrastructure Layer**
   - Multi-node Kubernetes cluster (Ansible-provisioned)
   - High-availability setup
   - Monitoring and logging stack

2. **GitOps Layer**
   - ArgoCD with HA configuration
   - App of Apps structure
   - Multi-environment support (dev, staging, prod)

3. **Application Layer**
   - At least 3 applications deployed
   - Different deployment patterns (Helm, Kustomize)
   - Progressive delivery for one app

4. **Security & Operations**
   - RBAC and AppProjects
   - Secret management
   - Backup and restore procedures
   - Monitoring and alerting

5. **CI/CD Integration**
   - Automated image builds
   - GitOps workflow for deployments
   - Notifications

### Deliverables
- Complete, working GitOps platform
- Documentation (architecture, runbooks, troubleshooting)
- Presentation/demo of the platform
- Lessons learned document

### Evaluation Criteria
- Functionality: Does it work as expected?
- Best Practices: Follows workshop teachings?
- Documentation: Clear and comprehensive?
- Creativity: Innovative solutions?

---

## Learning Path Recommendations

### Standard Path (4 weeks)
- **Week 1:** Modules 1-2
- **Week 2:** Modules 3-4
- **Week 3:** Modules 5-6
- **Week 4:** Modules 7-8
- **Week 5:** Final Project

### Intensive Path (2 weeks)
- **Week 1:** Modules 1-4
- **Week 2:** Modules 5-8 + Final Project

### Extended Path (6 weeks)
- **Weeks 1-2:** Modules 1-2
- **Weeks 3-4:** Modules 3-4
- **Weeks 5-6:** Modules 5-8
- **Weeks 7-8:** Final Project

## Prerequisites Review

### Required Knowledge
- Basic Linux command line
- Git basics (clone, commit, push)
- Basic Kubernetes concepts
- YAML syntax
- Basic networking concepts

### Required Tools
- Docker Desktop
- kubectl
- kind or minikube
- Git
- Text editor (VS Code recommended)

### Optional but Helpful
- Previous CI/CD experience
- Infrastructure as Code exposure
- Cloud platform familiarity

## Assessment & Certification

### Module Quizzes
Each module includes a short quiz to test understanding:
- 5-10 questions per module
- Multiple choice and short answer
- Immediate feedback

### Hands-On Validation
Practical exercises are validated through:
- Working deployments
- Screenshot submissions
- Code reviews (self or peer)

### Final Project Review
- Self-assessment checklist
- Optional peer review
- Community showcase opportunity

## Additional Resources

### Official Documentation
- [ArgoCD Docs](https://argo-cd.readthedocs.io/)
- [Ansible Docs](https://docs.ansible.com/)
- [Kubernetes Docs](https://kubernetes.io/docs/)

### Community
- ArgoCD Slack
- Ansible Community Forum
- CNCF Slack #argo-cd

### Further Learning
- Argo Workflows
- Argo Events
- Ansible Tower/AWX
- Advanced Kubernetes patterns

## Success Tips

1. **Practice Regularly:** 30 minutes daily is better than 3 hours once a week
2. **Take Notes:** Document your learnings and challenges
3. **Experiment:** Try variations of examples
4. **Ask Questions:** Use community resources
5. **Build Projects:** Apply learnings to real scenarios
6. **Review Often:** Revisit earlier modules to reinforce concepts

## Workshop Support

- **Troubleshooting Guide:** See [resources/troubleshooting.md](../resources/troubleshooting.md)
- **Cheat Sheets:** Quick reference guides in [resources/cheatsheets/](../resources/cheatsheets/)
- **Additional Resources:** Curated links in [resources/additional-resources.md](../resources/additional-resources.md)

---

**Ready to start?** Begin with [Module 1: GitOps & ArgoCD Introduction](../module-01-gitops-argocd-intro/README.md)!
