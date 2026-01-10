# ArgoCD & Ansible Workshop

A comprehensive hands-on workshop for learning GitOps with ArgoCD and infrastructure automation with Ansible.

## 🎯 Workshop Overview

This workshop provides a structured learning path from GitOps fundamentals to advanced ArgoCD patterns and Ansible automation. Through 8 progressive modules with hands-on labs, you'll gain practical experience deploying and managing applications using modern DevOps practices.

## 📚 What You'll Learn

- **GitOps Principles**: Understand declarative infrastructure and Git as single source of truth
- **ArgoCD Mastery**: Deploy, manage, and automate Kubernetes applications
- **Deployment Patterns**: Work with raw YAML, Helm charts, and Kustomize
- **Advanced Patterns**: Implement App of Apps, ApplicationSets, and RBAC
- **Ansible Fundamentals**: Automate infrastructure provisioning and configuration
- **Integration**: Combine Ansible and ArgoCD for complete infrastructure automation

## 👥 Target Audience

This workshop is designed for:
- DevOps Engineers looking to implement GitOps practices
- Kubernetes administrators seeking automation tools
- Platform engineers building deployment pipelines
- Developers interested in modern deployment workflows

## ✅ Prerequisites

### Required Software
- **Docker Desktop** (or Docker Engine + Docker Compose)
- **kubectl** (latest stable version)
- **kind** or **minikube** (for local Kubernetes clusters)
- **Git** (2.x or later)
- **GitHub Account** (for hosting workshop repositories)

### Optional but Recommended
- **ArgoCD CLI** (can be installed during workshop)
- **Ansible** (2.9 or later)
- **Helm** (3.x)

### Required Knowledge
- Basic command line/terminal skills
- Fundamental Kubernetes concepts (Pods, Deployments, Services)
- Basic YAML syntax understanding
- Git basics (clone, commit, push)

See [docs/00-prerequisites.md](docs/00-prerequisites.md) for detailed installation instructions.

## 📖 Workshop Modules

### Module 1: GitOps & ArgoCD Introduction (2-3 hours)
Introduction to GitOps principles and ArgoCD basics. Set up your first GitOps workflow.
- [Start Module 1](module-01-gitops-argocd-intro/README.md)

### Module 2: Deployment Patterns (3-4 hours)
Learn different application deployment methods with ArgoCD.
- [Start Module 2](module-02-deployment-patterns/README.md)

### Module 3: Advanced ArgoCD Patterns (3-4 hours)
Master advanced patterns including App of Apps and ApplicationSets.
- [Start Module 3](module-03-advanced-patterns/README.md)

### Module 4: ArgoCD in Practice (3-4 hours)
Progressive delivery, CI/CD integration, and notifications.
- [Start Module 4](module-04-argocd-in-practice/README.md)

### Module 5: Ansible Fundamentals (3-4 hours)
Learn Ansible basics: playbooks, inventory, and variables.
- [Start Module 5](module-05-ansible-fundamentals/README.md)

### Module 6: Ansible Roles & Best Practices (3-4 hours)
Create reusable Ansible roles and follow best practices.
- [Start Module 6](module-06-ansible-roles/README.md)

### Module 7: Infrastructure Automation (3-4 hours)
Automate server provisioning and application deployment.
- [Start Module 7](module-07-infrastructure-automation/README.md)

### Module 8: Ansible + ArgoCD Integration (4-5 hours)
Combine Ansible and ArgoCD for complete infrastructure automation.
- [Start Module 8](module-08-ansible-argocd-integration/README.md)

### Final Project (5-8 hours)
Apply everything you've learned in a comprehensive capstone project.
- [View Project Requirements](final-project/README.md)

## ⏱️ Time Commitment

- **Total Duration**: 3-4 weeks
- **Weekly Commitment**: 5-10 hours
- **Total Hours**: 25-35 hours
- **Format**: Self-paced with hands-on labs

## 🚀 Getting Started

### Quick Start

1. **Clone this repository**
   ```bash
   git clone https://github.com/YOUR_USERNAME/argocd-ansible-workshop.git
   cd argocd-ansible-workshop
   ```

2. **Verify prerequisites**
   ```bash
   ./scripts/verify-prerequisites.sh
   ```

3. **Set up your environment**
   ```bash
   ./scripts/setup-environment.sh
   ```

4. **Start with Module 1**
   ```bash
   cd module-01-gitops-argocd-intro
   cat README.md
   ```

### Detailed Setup

For step-by-step environment setup instructions, see [docs/01-setup-guide.md](docs/01-setup-guide.md).

## 📁 Repository Structure

```
argocd-ansible-workshop/
├── README.md                           # This file
├── docs/                               # Workshop documentation
├── module-01-gitops-argocd-intro/      # Module 1: GitOps basics
├── module-02-deployment-patterns/      # Module 2: Deployment methods
├── module-03-advanced-patterns/        # Module 3: Advanced ArgoCD
├── module-04-argocd-in-practice/       # Module 4: Real-world usage
├── module-05-ansible-fundamentals/     # Module 5: Ansible basics
├── module-06-ansible-roles/            # Module 6: Ansible roles
├── module-07-infrastructure-automation/# Module 7: Infrastructure
├── module-08-ansible-argocd-integration/# Module 8: Integration
├── final-project/                      # Capstone project
├── scripts/                            # Utility scripts
└── resources/                          # Cheatsheets and references
```

## 🔧 Utility Scripts

- `scripts/verify-prerequisites.sh` - Check if required tools are installed
- `scripts/setup-environment.sh` - Set up the workshop environment (kind cluster + ArgoCD)
- `scripts/cleanup.sh` - Clean up workshop resources

## 📖 Additional Resources

- [ArgoCD CLI Cheatsheet](resources/cheatsheets/argocd-cli.md)
- [kubectl Cheatsheet](resources/cheatsheets/kubectl.md)
- [Ansible Cheatsheet](resources/cheatsheets/ansible.md)
- [Troubleshooting Guide](resources/troubleshooting.md)
- [Additional Resources](resources/additional-resources.md)

## 🤝 Contributing

Contributions are welcome! If you find issues or have suggestions for improvements:

1. Fork the repository
2. Create a feature branch (`git checkout -b feature/improvement`)
3. Make your changes
4. Commit your changes (`git commit -am 'Add new feature'`)
5. Push to the branch (`git push origin feature/improvement`)
6. Create a Pull Request

Please ensure your contributions:
- Follow existing code style and conventions
- Include appropriate documentation
- Test all examples and scripts
- Update README if adding new features

## 📝 License

This project is licensed under the MIT License - see the [LICENSE](LICENSE) file for details.

## 🙏 Acknowledgments

- [ArgoCD Documentation](https://argo-cd.readthedocs.io/)
- [Ansible Documentation](https://docs.ansible.com/)
- [Kubernetes Documentation](https://kubernetes.io/docs/)
- The open-source community for inspiration and tools

## 📧 Support

If you encounter issues:
1. Check the [Troubleshooting Guide](resources/troubleshooting.md)
2. Review module-specific README files
3. Open an issue in this repository

## 🎓 Learning Path Recommendation

1. **Week 1**: Modules 1-2 (GitOps fundamentals and deployment patterns)
2. **Week 2**: Modules 3-4 (Advanced ArgoCD patterns and practices)
3. **Week 3**: Modules 5-6 (Ansible fundamentals and roles)
4. **Week 4**: Modules 7-8 (Infrastructure automation and integration)
5. **Week 5**: Final project (apply all skills)

---

**Ready to start?** Head over to [Module 1](module-01-gitops-argocd-intro/README.md) to begin your GitOps journey! 🚀
