# AWS Security and Compute Architecture — Day 6

## 1. Overview

Day 6 extends the AWS network foundation created on Day 5 by introducing secure AWS compute resources.

The infrastructure provisions an Amazon EC2 instance inside the existing VPC and public subnet, protected by an EC2 Security Group and an IAM instance profile.

The instance is configured for AWS Systems Manager (SSM) access without requiring inbound SSH access.

## 2. Architecture

```text
                    AWS Cloud
                        |
                    Existing VPC
                        |
                  Public Subnet
                        |
                EC2 Security Group
                 (No inbound rules)
                        |
                   EC2 Instance
                 Amazon Linux 2023
                        |
                  Docker Installed
                        |
                 IAM Instance Profile
                        |
             AmazonSSMManagedInstanceCore
                        |
                AWS Systems Manager
```

## 3. Security Components

### EC2 Security Group

- Attached to the EC2 instance.
- No inbound rules are configured.
- Outbound traffic is allowed for required connectivity.
- SSH access is not exposed.

### IAM Role and Instance Profile

An IAM role is created for the EC2 instance.

The role uses the AWS-managed policy:

`AmazonSSMManagedInstanceCore`

The IAM instance profile attaches the role to the EC2 instance, allowing Systems Manager to manage it securely.

## 4. Compute Components

The compute module provisions:

- Amazon Linux 2023 EC2 instance.
- Configurable instance type.
- Existing public subnet from Day 5.
- Security Group from the security module.
- IAM instance profile.
- Encrypted 8 GB gp3 root EBS volume.
- IMDSv2 enforcement.
- Docker installation through EC2 user data.

## 5. Terraform Structure

```text
infra/terraform/
├── modules/
│   ├── network/
│   ├── security/
│   │   └── main.tf
│   └── compute/
│       └── main.tf
└── environments/
    └── dev/
        ├── main.tf
        ├── outputs.tf
        └── variables.tf
```

### Security Module

Responsible for:

- EC2 Security Group.
- IAM role.
- IAM policy attachment.
- IAM instance profile.

### Compute Module

Responsible for:

- Amazon Linux 2023 AMI lookup.
- EC2 instance provisioning.
- Storage configuration.
- Instance metadata security.
- Docker installation.

## 6. Validation

The following checks are used to validate the deployment:

```bash
terraform validate
terraform plan
terraform apply
```

Retrieve the instance ID:

```bash
terraform output -raw ec2_instance_id
```

Check EC2 status:

```bash
aws ec2 describe-instances \
  --instance-ids "$(terraform output -raw ec2_instance_id)" \
  --query "Reservations[].Instances[].State.Name" \
  --output text
```

Check SSM registration:

```bash
aws ssm describe-instance-information
```

Verify Docker after connecting through SSM:

```bash
docker --version
sudo systemctl status docker
```

Verify that the Security Group has no inbound rules:

```bash
aws ec2 describe-security-groups \
  --group-ids "$(terraform output -raw ec2_security_group_id)" \
  --query "SecurityGroups[].IpPermissions"
```

Expected inbound permission result:

```json
[]
```

## 7. Security Considerations

- No inbound SSH access is required.
- EC2 access is managed through Systems Manager.
- The EC2 IAM role follows the principle of least privilege as far as the attached AWS-managed SSM policy allows.
- Root EBS storage is encrypted.
- IMDSv2 is enforced.
- The instance uses the existing Day 5 network instead of creating a duplicate VPC.

## 8. Cost Considerations

The following AWS resources may incur charges:

- EC2 instance.
- EBS volume.
- Public IPv4 address.
- Data transfer.

Review running resources and destroy test infrastructure when it is no longer required.

## 9. Outcome

Day 6 introduces the secure compute layer of the AWS platform.

The infrastructure is prepared for the next stage: container image storage and application deployment using Amazon ECR.