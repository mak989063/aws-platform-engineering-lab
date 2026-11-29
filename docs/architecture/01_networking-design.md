# AWS Platform Engineering Lab – Network Architecture

## 1. Overview

This document describes the network architecture for the
AWS Platform Engineering Lab.

The design uses a custom AWS VPC in the Mumbai region,
distributed across two Availability Zones.

## 2. Architecture goals

- Build a reusable and scalable network foundation.
- Distribute workloads across two Availability Zones.
- Separate public, application, and database network tiers.
- Keep application and database workloads private.
- Prepare the network for future EC2 and Amazon EKS workloads.
- Use Terraform for infrastructure provisioning.
- Minimise unnecessary AWS costs in the learning environment.

## 3. AWS configuration

| Setting | Value |
|---|---|
| Region | ap-south-1 |
| VPC CIDR | 10.0.0.0/16 |
| Availability Zones | ap-south-1a, ap-south-1b |
| Environment | dev |
| Infrastructure as Code | Terraform |

## 4. Subnet allocation

| Subnet | Availability Zone | CIDR | Purpose |
|---|---|---|---|
| public-a | ap-south-1a | 10.0.0.0/24 | Public-facing resources |
| public-b | ap-south-1b | 10.0.1.0/24 | Public-facing resources |
| private-app-a | ap-south-1a | 10.0.16.0/20 | Application workloads |
| private-app-b | ap-south-1b | 10.0.32.0/20 | Application workloads |
| private-db-a | ap-south-1a | 10.0.48.0/24 | Database workloads |
| private-db-b | ap-south-1b | 10.0.49.0/24 | Database workloads |

## 5. Routing strategy

### Public route table

- Local VPC route: 10.0.0.0/16
- Default route: 0.0.0.0/0 through the Internet Gateway
- Associated with both public subnets

### Private application route tables

- Local VPC route only in the initial implementation.
- No direct Internet Gateway route.
- NAT Gateway or VPC endpoints can be introduced later.

### Private database route tables

- Local VPC route only in the initial implementation.
- No direct Internet Gateway route.
- Database access will be controlled through security groups.

## 6. Network components

- One custom VPC
- Six subnets across two Availability Zones
- One Internet Gateway
- Public and private route tables
- Route table associations
- Security groups
- VPC DNS support and DNS hostnames

## 7. Security principles

- Do not expose application or database workloads directly to the internet.
- Use security groups to control traffic between network tiers.
- Avoid unrestricted inbound access.
- Use IAM Identity Center and temporary AWS credentials.
- Do not store AWS credentials or secrets in Git.

## 8. Cost considerations

The VPC, subnets, route tables, and Internet Gateway do not
have hourly charges.

NAT Gateways, load balancers, compute resources, and other
services can incur charges. They will be introduced in
separate practical exercises after reviewing their costs.

## 9. Future enhancements

- NAT Gateway and private outbound connectivity
- VPC endpoints
- VPC Flow Logs
- Application Load Balancer
- EC2 application deployment
- Amazon EKS networking
- Network security and connectivity testing

## 10. Design status

Status: Proposed – pending Terraform implementation and validation.
