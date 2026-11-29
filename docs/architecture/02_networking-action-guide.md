# AWS Platform Engineering Lab – Networking Guide

## 1. Overview

This document explains the AWS networking foundation implemented in the `aws-platform-engineering-lab` repository.

The objective is to build a scalable, multi-Availability-Zone AWS network using Terraform while keeping infrastructure costs as low as possible.

This project follows practical Platform Engineering principles:

- Infrastructure as Code (IaC).
- Modular Terraform design.
- Multi-AZ network architecture.
- Separation of public, application and database workloads.
- Cost-conscious AWS resource provisioning.
- Infrastructure verification using AWS CLI.
- Git-based version control and documentation.

**AWS Region:** `ap-south-1` (Mumbai)

**Environment:** `dev`

**VPC CIDR:** `10.0.0.0/16`

## 2. Architecture overview

The VPC is designed across two Availability Zones with six subnets.

There are three logical network tiers:

1. Public tier – internet-facing infrastructure.
2. Private application tier – application workloads.
3. Private database tier – database workloads.

### Network architecture

```text
                         AWS CLOUD
                    Region: ap-south-1
                              |
                     Custom VPC
                     10.0.0.0/16
                              |
                  Internet Gateway (IGW)
                              |
                    Public Route Table
                     0.0.0.0/0 -> IGW
                              |
              +---------------+---------------+
              |                               |
          AZ: ap-south-1a                AZ: ap-south-1b
              |                               |
       +------+-------+                +------+-------+
       |              |                |              |
   Public-A       Private-App-A     Public-B      Private-App-B
   10.0.0.0/24    10.0.16.0/20     10.0.1.0/24   10.0.32.0/20
       |              |                |              |
       |          App Route Table      |          App Route Table
       |          Local Only           |          Local Only
       |                               | 
       |                         Private DB-B
       |                         10.0.49.0/24
       |                               |
       |                         DB Route Table
       |                         Local Only
       |
   Private DB-A
   10.0.48.0/24
       |
   DB Route Table
   Local Only
```

The diagram is a logical representation of the network tiers. Each route table is shared by its two corresponding subnets.

## 3. VPC and subnet CIDR design

The VPC uses the private IPv4 range `10.0.0.0/16`.

The six subnet CIDRs are allocated without overlapping.

| Subnet | Availability Zone | CIDR |
|---|---|---|
| public-a | ap-south-1a | 10.0.0.0/24 |
| public-b | ap-south-1b | 10.0.1.0/24 |
| private-app-a | ap-south-1a | 10.0.16.0/20 |
| private-app-b | ap-south-1b | 10.0.32.0/20 |
| private-db-a | ap-south-1a | 10.0.48.0/24 |
| private-db-b | ap-south-1b | 10.0.49.0/24 |

### Why two Availability Zones?

Deploying network tiers across two Availability Zones provides a foundation for:

- High availability.
- Workload distribution.
- Availability Zone failure tolerance.
- Future multi-AZ application deployments.
- Independent scaling of workloads.

### Why different subnet sizes?

Application subnets use `/20` to reserve a larger address range for future workloads.

Public and database subnets use `/24` because their initial expected address requirements are smaller.

AWS reserves five IPv4 addresses in every subnet, so usable addresses are fewer than the total CIDR capacity.

**Future consideration:** EKS workloads can consume substantial subnet IP capacity. The current CIDR allocation must be reviewed before deploying EKS, including pod networking and secondary CIDR requirements.

## 4. Routing architecture

Three route tables provide separate routing boundaries.

### 4.1 Public route table

Associated subnets:

- public-a
- public-b

Routes:

| Destination | Target |
|---|---|
| 10.0.0.0/16 | local |
| 0.0.0.0/0 | Internet Gateway |

The default route sends internet-bound IPv4 traffic through the Internet Gateway.

A public route alone does not guarantee internet connectivity. Instances also need suitable public IPv4 addressing and security rules.

### 4.2 Private application route table

Associated subnets:

- private-app-a
- private-app-b

Route:

| Destination | Target |
|---|---|
| 10.0.0.0/16 | local |

There is currently no Internet Gateway or NAT Gateway default route.

### 4.3 Private database route table

Associated subnets:

- private-db-a
- private-db-b

Route:

| Destination | Target |
|---|---|
| 10.0.0.0/16 | local |

Database subnets do not have direct internet routing.

### Why separate application and database route tables?

Separating route tables allows independent routing policies.

For example:

- Application subnets may eventually require controlled outbound connectivity.
- Database subnets should generally remain without direct internet access.
- Future network changes can be applied independently to each workload tier.

Route table separation alone does not provide complete security isolation. Security groups and network ACLs must also be designed appropriately.

## 5. Internet Gateway

An Internet Gateway is attached to the custom VPC.

It enables internet routing for resources that have:

- A route to the Internet Gateway.
- Appropriate public IPv4 addressing.
- Permissive security group and network ACL rules.
- Applicable network connectivity requirements.

The Internet Gateway itself does not charge an hourly attachment fee.

However, public IPv4 addresses and data transfer can incur charges.

## 6. Terraform implementation

The networking module is located at:

```text
terraform/
├── environments/
│   └── dev/
│       ├── versions.tf
│       ├── providers.tf
│       ├── main.tf
│       ├── variables.tf
│       ├── outputs.tf
│       └── terraform.tfvars.example
│
└── modules/
    └── networking/
        ├── main.tf
        ├── variables.tf
        └── outputs.tf
```

### Module design

The root module is responsible for:

- Environment-specific configuration.
- AWS provider configuration.
- Passing input variables to child modules.
- Exposing module outputs.

The networking child module is responsible for:

- VPC creation.
- Subnet creation.
- Internet Gateway attachment.
- Route table creation.
- Route table associations.
- Networking outputs.

### Terraform techniques used

The implementation demonstrates:

**Resource references**

```hcl
vpc_id = aws_vpc.this.id
```

**Dynamic resource creation**

```hcl
for_each = var.subnets
```

**Filtering subnet maps**

```hcl
for_each = {
  for name, subnet in var.subnets :
  name => subnet
  if startswith(name, "private-app-")
}
```

**Dynamic subnet references**

```hcl
subnet_id = aws_subnet.this[each.key].id
```

**Module output references**

```hcl
value = module.networking.private_app_route_table_id
```

These techniques help build reusable infrastructure modules rather than hardcoding individual resources.

## 7. Deployment and validation

### Prerequisites

- Terraform CLI.
- AWS CLI.
- AWS IAM Identity Center authentication.
- Appropriate AWS permissions.
- Git.

The development environment uses the AWS profile `mani-devops` and region `ap-south-1`.

Authenticate:

```bash
aws sso login --profile mani-devops
```

Verify identity:

```bash
aws sts get-caller-identity
```

Navigate to the environment:

```bash
cd terraform/environments/dev
```

Format:

```bash
terraform fmt -recursive ../../modules/networking
```

Initialize:

```bash
terraform init
```

Validate:

```bash
terraform validate
```

Review the proposed infrastructure changes:

```bash
terraform plan
```

Apply only after reviewing the plan and confirming the cost implications:

```bash
terraform apply
```

**Important:** Never apply infrastructure changes without inspecting the Terraform plan first.

## 8. AWS CLI verification

Terraform state alone should not be treated as proof that AWS resources are configured correctly.

Use AWS CLI to verify the actual infrastructure.

### Verify VPC

```bash
aws ec2 describe-vpcs \
  --filters "Name=tag:Project,Values=aws-platform-engineering-lab" \
  --region ap-south-1
```

### Verify subnets

```bash
aws ec2 describe-subnets \
  --filters "Name=vpc-id,Values=$(terraform output -raw vpc_id)" \
  --region ap-south-1
```

### Verify public route table

```bash
aws ec2 describe-route-tables \
  --route-table-ids "$(terraform output -raw public_route_table_id)" \
  --region ap-south-1
```

Expected:

- Local route to `10.0.0.0/16`.
- Default route `0.0.0.0/0` to the Internet Gateway.
- Associations with both public subnets.

### Verify private application route table

```bash
aws ec2 describe-route-tables \
  --route-table-ids "$(terraform output -raw private_app_route_table_id)" \
  --region ap-south-1
```

Expected:

- Local route to `10.0.0.0/16`.
- Associations with both application subnets.
- No internet default route.

### Verify private database route table

```bash
aws ec2 describe-route-tables \
  --route-table-ids "$(terraform output -raw private_db_route_table_id)" \
  --region ap-south-1
```

Expected:

- Local route to `10.0.0.0/16`.
- Associations with both database subnets.
- No internet default route.

## 9. Cost-conscious architecture

This lab is designed with a strong emphasis on minimizing AWS expenses.

### Resources currently implemented

| Resource | Additional hourly charge |
|---|---:|
| VPC | None |
| Six subnets | None |
| Internet Gateway | None |
| Route tables | None |
| Route table associations | None |

Other services and usage, including public IPv4 addresses, NAT Gateways, compute resources and data transfer, may incur charges.

### Resources intentionally deferred

| Resource | Decision |
|---|---|
| NAT Gateway | Avoid initially |
| Application Load Balancer | Defer |
| EKS managed cluster | Learn locally first |
| RDS | Defer |
| VPC Flow Logs | Defer |
| Interface VPC endpoints | Defer |

### Project cost policy

The monthly AWS spending ceiling is ₹300.

Paid experiments require explicit approval before provisioning.

Development should prioritize:

- Local Kubernetes using kind.
- Docker-based experiments.
- Terraform validation and testing.
- GitHub Actions.
- AWS CLI.
- Short-lived AWS resources when necessary.

The ₹300 limit is a project policy, not an AWS-enforced spending cap. Billing alerts and regular cost reviews are still necessary.

## 10. Security considerations

The current networking foundation is not a complete production security implementation.

Future improvements include:

- Security groups for public, application and database tiers.
- Network ACL evaluation.
- Controlled administrative access.
- Least-privilege IAM permissions.
- Private access to selected AWS services where cost-effective.
- Network traffic monitoring.

Do not expose database services directly to the public internet.

Application-to-database access should be explicitly allowed only for required ports and source security groups.

## 11. Future roadmap

The networking module will evolve incrementally.

| Component | Status |
|---|---|
| Custom VPC | Completed |
| DNS support and hostnames | Completed |
| Six subnets across two AZs | Completed |
| Internet Gateway | Completed |
| Public route table | Completed |
| Public subnet associations | Completed |
| Private application route table | Implemented |
| Private database route table | Implemented |
| Private subnet associations | Implemented |
| Public IP assignment policy | Planned |
| Security groups | Planned |
| Network ACLs | Planned |
| VPC Flow Logs | Deferred |
| VPC endpoints | Deferred |
| NAT Gateway | Deferred due to cost |

## 12. Architecture Decision: Network Segmentation

The networking module uses separate route tables to isolate public, application and database subnet routing policies.

- **Public subnets:** Route internet-bound traffic through the Internet Gateway.
- **Private application subnets:** Use local VPC routing only.
- **Private database subnets:** Use local VPC routing only.

This design provides independent routing boundaries for different workload tiers while retaining internal VPC connectivity.

Security Groups will provide workload-level traffic controls as part of the next security implementation phase.

NAT Gateway provisioning is deferred to avoid unnecessary recurring infrastructure costs in the development environment.

## 13. Contributing and learning

This repository is a hands-on learning project.

Contributors are encouraged to:

1. Understand the network architecture before making changes.
2. Follow the Terraform module structure.
3. Keep resource naming consistent.
4. Use variables instead of hardcoded environment-specific values where appropriate.
5. Run `terraform fmt` and `terraform validate`.
6. Review Terraform plans before applying.
7. Verify deployed resources through AWS CLI.
8. Document architecture decisions and cost implications.

Never commit:

- Terraform state files.
- AWS credentials.
- Private keys.
- Sensitive `.tfvars` files.
- Terraform plan files containing sensitive information.

The repository should contain example configuration files such as `terraform.tfvars.example`, not real credentials or secrets.

---

**Project:** AWS Platform Engineering Lab  
**Environment:** Development  
**Region:** ap-south-1  
**Infrastructure as Code:** Terraform  
**Design principle:** Reusable, verifiable, secure and cost-conscious cloud infrastructure.
