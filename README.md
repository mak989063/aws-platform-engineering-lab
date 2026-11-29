# AWS Platform Engineering Lab

<p align="center">
  <strong>Designing, building and automating cloud infrastructure using modern Platform Engineering practices.</strong>
</p>

<p align="center">
  <img src="https://img.shields.io/badge/Cloud-AWS-orange" alt="AWS"/>
  <img src="https://img.shields.io/badge/IaC-Terraform-7B42BC" alt="Terraform"/>
  <img src="https://img.shields.io/badge/CI%2FCD-GitHub%20Actions-2088FF" alt="GitHub Actions"/>
  <img src="https://img.shields.io/badge/Approach-Cost%20Optimized-success" alt="Cost Optimized"/>
  <img src="https://img.shields.io/badge/Status-Active%20Development-yellow" alt="Active Development"/>
</p>

---

## About This Project

The **AWS Platform Engineering Lab** is a hands-on engineering project focused on designing, implementing, automating and operating cloud infrastructure using modern DevOps and Platform Engineering practices.

The objective is to go beyond individual cloud services and understand how enterprise-grade infrastructure platforms are designed, secured, automated, monitored and maintained.

This repository serves as a practical engineering environment for exploring:

- Infrastructure as Code (IaC).
- AWS cloud architecture and networking.
- Cloud security and governance.
- CI/CD and deployment automation.
- Containerization and Kubernetes.
- Platform automation and developer experience.
- Monitoring and observability.
- Cloud cost optimization.

All implementations are developed incrementally, with an emphasis on reusable Terraform modules, practical validation, architecture documentation and operational best practices.

## Project Objectives

- Design reusable and modular cloud infrastructure.
- Build scalable and highly available AWS architectures.
- Implement secure cloud environments using IAM and network security controls.
- Automate infrastructure provisioning and deployment.
- Develop reusable CI/CD workflows.
- Explore Kubernetes-based application platforms.
- Implement monitoring, logging and observability.
- Apply cloud governance and cost optimization practices.
- Develop practical automation using Python and Shell scripting.
- Document architecture decisions, implementation procedures and operational learnings.

## Project Architecture

The initial infrastructure foundation is built around a custom AWS VPC distributed across multiple Availability Zones.

The network follows a three-tier logical architecture:

- **Public tier:** Internet-facing infrastructure.
- **Private application tier:** Application workloads.
- **Private database tier:** Database workloads.

The architecture is designed to support future extensions such as compute workloads, container platforms, security controls and observability.

**AWS Region:** `ap-south-1` (Mumbai)

**Development VPC CIDR:** `10.0.0.0/16`

For detailed implementation information, refer to the [Networking Architecture and Implementation Guide](docs/architecture/02_networking-action-guide.md).

## Project Modules

This repository covers the following Platform Engineering domains:

### 1. AWS Infrastructure and Networking
VPC architecture, subnet design, routing, connectivity, network segmentation and cloud infrastructure foundations.

### 2. Cloud Security and IAM
Identity and access management, least-privilege access, role-based permissions, security controls and cloud security best practices.

### 3. Infrastructure as Code
Terraform modules, reusable infrastructure components, environment management, state management, validation and infrastructure testing.

### 4. Compute and Storage
Cloud compute services, storage architectures, scalable infrastructure and workload deployment patterns.

### 5. Containerization and Kubernetes
Docker, Kubernetes, container orchestration, Helm, workload management and cluster operations.

### 6. CI/CD and Deployment Automation
GitHub Actions, reusable workflows, infrastructure pipelines, deployment automation and release engineering.

### 7. Platform Engineering and Developer Experience
Internal developer platforms, reusable deployment patterns, self-service infrastructure, automation and platform capabilities.

### 8. Monitoring and Observability
Metrics, logging, alerting, Prometheus, Grafana, infrastructure monitoring and operational visibility.

### 9. Cloud Governance and Cost Optimization
Cloud financial management, resource governance, tagging strategies, cost monitoring and optimization practices.

### 10. Infrastructure Testing and Validation
Terraform validation, automated testing, policy checks, infrastructure verification and deployment quality controls.

### 11. Python and Shell Automation
Cloud automation, operational scripting, AWS SDK integration, CLI tooling and infrastructure utilities.

Each domain will contain practical implementations, reusable code, architecture documentation and operational guidance as the project evolves.

## Technology Stack

| Category | Technologies |
|---|---|
| Cloud Platform | AWS |
| Infrastructure as Code | Terraform, CloudFormation |
| Cloud CLI and SDK | AWS CLI, boto3 |
| Scripting | Python, Bash |
| Containers | Docker |
| Container Orchestration | Kubernetes, Helm |
| CI/CD | GitHub Actions |
| Monitoring | Prometheus, Grafana |
| Security | IAM, Security Groups, automated security scanning |
| Version Control | Git, GitHub |
| Development Environment | macOS, VS Code |

Technologies will be introduced progressively based on the requirements of each implementation.

## Repository Structure

```text
aws-platform-engineering-lab/
│
├── README.md
│
├── docs/
│   ├── architecture/
│   ├── decisions/
│   ├── runbooks/
│   └── interview-preparation/
│
├── terraform/
│   ├── bootstrap/
│   ├── environments/
│   │   ├── dev/
│   │   └── staging/
│   │
│   └── modules/
│       ├── networking/
│       ├── security/
│       ├── iam/
│       ├── compute/
│       ├── load-balancer/
│       ├── eks/
│       ├── monitoring/
│       └── storage/
│
├── scripts/
│
├── tests/
│   ├── terraform/
│   └── integration/
│
└── .github/
    └── workflows/
```

The repository structure is designed to support modular implementations and future expansion. Some directories are reserved for upcoming work.

## Getting Started

### Prerequisites

The following tools are required for the corresponding exercises:

- Terraform CLI
- AWS CLI
- Git
- Visual Studio Code
- AWS account with appropriate permissions
- Docker and Kubernetes tools for container-related exercises

### AWS Authentication

This project uses AWS IAM Identity Center authentication instead of long-lived IAM access keys.

Authenticate with your configured AWS profile:

```bash
aws sso login --profile YOUR_AWS_PROFILE
```

Verify the authenticated identity:

```bash
aws sts get-caller-identity
```

### Terraform Setup

Navigate to the development environment:

```bash
cd terraform/environments/dev
```

Initialize Terraform:

```bash
terraform init
```

Format the configuration:

```bash
terraform fmt -recursive ../../modules/networking
```

Validate the configuration:

```bash
terraform validate
```

Review the proposed infrastructure changes:

```bash
terraform plan
```

Apply only after reviewing the plan and understanding the resource and cost implications:

```bash
terraform apply
```

**Important:** Environment-specific configuration and AWS credentials must be supplied by the user. Never commit sensitive credentials, private keys, Terraform state files or real `.tfvars` files.

## Cost Optimization Philosophy

This project follows a cost-conscious cloud engineering approach.

The goal is to gain practical experience with enterprise cloud architecture without maintaining expensive infrastructure continuously.

### Cost management principles

- Prefer local development and simulation wherever possible.
- Avoid unnecessary always-on cloud resources.
- Avoid expensive managed services unless required for a practical exercise.
- Use local Kubernetes environments for initial experimentation.
- Provision cloud compute resources only when necessary.
- Review Terraform plans before deployment.
- Clean up temporary resources after experiments.
- Evaluate the cost of every new AWS service before provisioning.

**Monthly AWS spending ceiling: ₹300.**

Occasional paid experiments are permitted only after reviewing the expected charges and obtaining explicit approval.

This is a project budget, not an AWS-enforced spending cap. Billing alerts and regular cost reviews remain essential.

## Engineering Principles

The project follows these engineering principles:

1. **Infrastructure as Code:** Manage infrastructure through version-controlled configuration.
2. **Modularity:** Build reusable and maintainable infrastructure components.
3. **Security by Design:** Apply least privilege and appropriate security boundaries.
4. **Automation First:** Reduce repetitive operational activities.
5. **Scalability:** Design infrastructure with future growth in mind.
6. **Observability:** Make systems measurable and diagnosable.
7. **Cost Awareness:** Consider financial impact in architecture decisions.
8. **Documentation:** Record design decisions and implementation procedures.
9. **Verification:** Validate actual deployed infrastructure and application behavior.
10. **Continuous Improvement:** Refine architecture and automation through practical learning.

## Documentation

Architecture guides, implementation references, design decisions and operational procedures are maintained under the `docs/` directory.

| Document | Description |
|---|---|
| [Networking Architecture and Implementation Guide](docs/architecture/02_networking-action-guide.md) | VPC design, CIDR allocation, routing architecture, Terraform implementation, AWS CLI verification and cost considerations |

Additional documentation will be added as the project evolves.

## Contribution and Usage Guidelines

This repository is a practical engineering learning environment.

Anyone exploring or extending the project is encouraged to:

- Understand the architecture before modifying infrastructure.
- Follow the existing Terraform module structure.
- Prefer reusable resources and variables over unnecessary hardcoding.
- Follow consistent resource naming and tagging conventions.
- Run Terraform formatting and validation.
- Review deployment plans before applying changes.
- Verify infrastructure using AWS CLI.
- Document significant architecture decisions.
- Consider security and cost implications before introducing new resources.

Never commit:

- AWS credentials or access keys.
- Private keys or certificates.
- Terraform state files.
- Sensitive `.tfvars` files.
- Sensitive Terraform plan files.
- Application secrets or tokens.

## Project Philosophy

This is not simply a collection of AWS resource deployments.

It is an evolving Platform Engineering environment focused on understanding the complete infrastructure lifecycle:

**Design → Implement → Validate → Secure → Automate → Monitor → Optimize**

Every implementation should have a clear architectural purpose, reusable code, verification procedures and documented operational considerations.

---

<p align="center">
  <strong>Building practical Platform Engineering expertise, one implementation at a time.</strong>
</p>

<p align="center">
  AWS Platform Engineering Lab | Terraform | DevOps | Cloud Engineering
</p>
