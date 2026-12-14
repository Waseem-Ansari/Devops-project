
# Day 5 - Terraform AWS Network Architecture

## 1. Objective

The objective of Day 5 is to establish the AWS network foundation using Terraform.

The network infrastructure is designed to support a scalable and secure application deployment architecture.

Terraform is used as Infrastructure as Code (IaC) to provision and manage AWS networking resources.

## 2. Architecture Overview

The network architecture consists of:

- AWS VPC
- Two public subnets
- Two private subnets
- Internet Gateway
- Public route table
- Private route table
- Route table associations

## 3. Network Architecture

                         AWS CLOUD
                             |
                       VPC 10.0.0.0/16
                             |
                 +-----------+-----------+
                 |                       |
            Public Subnets          Private Subnets
                 |                       |
          +------+-------+         +-----+-------+
          |              |         |             |
       Public 1       Public 2   Private 1    Private 2
       10.0.1.0/24   10.0.2.0/24 10.0.11.0/24 10.0.12.0/24
          |              |         |             |
          +------+-------+         +-----+-------+
                 |                       |
          Public Route Table      Private Route Table
                 |
          Internet Gateway
                 |
              Internet

Note: The private subnets do not have a NAT Gateway or direct internet route in this stage.

## 4. IP Address Planning

| Resource | CIDR |
|---|---|
| VPC | 10.0.0.0/16 |
| Public Subnet 1 | 10.0.1.0/24 |
| Public Subnet 2 | 10.0.2.0/24 |
| Private Subnet 1 | 10.0.11.0/24 |
| Private Subnet 2 | 10.0.12.0/24 |

The subnets are distributed across two Availability Zones to provide a foundation for high availability.

## 5. AWS Resources

### VPC

Creates an isolated virtual network in AWS.

CIDR: 10.0.0.0/16

### Public Subnets

Two public subnets are created.

Public subnets use a route table containing a default route to the Internet Gateway.

### Private Subnets

Two private subnets are created.

Private subnets do not receive a direct route to the Internet Gateway.

### Internet Gateway

An Internet Gateway is attached to the VPC to provide internet connectivity to resources that have suitable public routing and addressing.

### Route Tables

Two route tables are configured:

- Public route table: includes the default route through the Internet Gateway.
- Private route table: provides VPC-local routing only at this stage.

### Route Table Associations

Each subnet is associated with its intended route table.

## 6. Terraform Project Structure

The network infrastructure is organized using reusable Terraform modules.

infra/
└── terraform/
    ├── modules/
    │   └── network/
    │       ├── main.tf
    │       ├── variables.tf
    │       └── outputs.tf
    │
    └── environments/
        └── dev/
            ├── main.tf
            ├── variables.tf
            ├── outputs.tf
            ├── versions.tf
            └── terraform.tfvars.example

## 7. Terraform Workflow

The infrastructure workflow follows these steps:

1. Terraform initialization.
2. Terraform formatting.
3. Terraform validation.
4. Terraform execution plan.
5. Plan review.
6. Infrastructure application.
7. Output verification.
8. AWS resource verification.

Commands used:

terraform init
terraform fmt -recursive
terraform validate
terraform plan
terraform apply

The execution plan must be reviewed before applying infrastructure changes.

## 8. Terraform Module Design

The network module separates reusable networking logic from environment-specific configuration.

The development environment supplies the network variables to the module.

This approach supports future environments such as staging and production without duplicating the network implementation.

## 9. Security Considerations

- Public and private subnets are separated.
- Private subnets do not have direct internet routing.
- No application security groups are opened as part of this stage.
- AWS credentials are managed outside the source repository.
- Terraform state and sensitive variable files must not be committed.
- IAM permissions should follow least-privilege principles.

## 10. Cost Considerations

The Day 5 network foundation does not create:

- NAT Gateway
- EC2 instances
- Application Load Balancer
- EKS cluster

VPCs, subnets, route tables and Internet Gateways generally do not have hourly charges.

However, public IPv4 addresses and additional services can incur charges. Always review AWS pricing and the actual resources created.

## 11. Expected Outcome

After successful deployment:

- VPC is available.
- Two public subnets exist.
- Two private subnets exist.
- Internet Gateway is attached.
- Public routing is configured.
- Private routing is configured.
- Terraform outputs expose the relevant network resource IDs.

## 12. Next Stage

Day 6 - AWS Security Groups, IAM and EC2 Infrastructure.
