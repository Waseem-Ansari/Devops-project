# Enterprise AWS DevOps Platform — Final Architecture

## 1. Project Overview

The Enterprise AWS DevOps Platform demonstrates an automated infrastructure provisioning, container build, security scanning, and application deployment workflow on AWS.

The platform combines Infrastructure as Code, CI/CD automation, containerization, cloud security, monitoring, and deployment recovery.

## 2. Technology Stack

| Area | Technology |
|---|---|
| Application | Python Flask |
| Containerization | Docker |
| Source Control | Git and GitHub |
| CI/CD | GitHub Actions and Jenkins |
| Infrastructure as Code | Terraform |
| Cloud Platform | AWS |
| Container Registry | Amazon ECR |
| Authentication | GitHub OIDC and IAM |
| Deployment | AWS Systems Manager |
| Code Quality | SonarQube Cloud |
| Vulnerability Scanning | Trivy |
| Monitoring | Amazon CloudWatch |



## 3. Architecture Flow

1. Developer pushes application changes to GitHub.
2. GitHub Actions executes application validation and CI.
3. Docker builds the application image.
4. SonarQube and Trivy perform code and vulnerability analysis.
5. Terraform manages AWS infrastructure.
6. GitHub OIDC provides short-lived AWS credentials.
7. The container image is published to Amazon ECR.
8. AWS Systems Manager deploys the image to EC2.
9. Application health is validated.
10. CloudWatch collects metrics and logs.
11. The rollback runbook supports recovery to a previous image.

## 4. Infrastructure Components

- VPC and networking.
- Public subnet and internet routing.
- EC2 compute.
- Security groups.
- IAM roles and instance profiles.
- Systems Manager integration.
- Amazon ECR.
- S3 remote Terraform state.
- CloudWatch log groups and metrics.

## 5. Security Controls

- GitHub OIDC authentication.
- IAM least-privilege permissions.
- ECR image tag immutability.
- Image vulnerability scanning.
- Source dependency and secret scanning.
- No AWS access keys committed to GitHub.
- IMDSv2 enforcement on EC2.

## 6. Reliability and Recovery

- Application health checks.
- SSM deployment verification.
- Previous image retention in ECR.
- Documented rollback procedure.
- Failure simulation and recovery evidence.

## 7. Monitoring

- EC2 CPU utilization.
- Linux memory utilization.
- Linux disk utilization.
- Centralized application logs.
- System logs.
- CloudWatch alarm configuration.

## 8. Infrastructure State Management

Terraform state is stored remotely in Amazon S3 with encryption and versioning.

Native S3 state locking is used where configured.

The remote state backend must be preserved during temporary compute cleanup.

## 9. Cost Management

Development compute resources are created only when needed.

Temporary EC2 resources are destroyed after practical validation where appropriate.

Log retention and ECR image lifecycle policies help manage storage usage.


## 10. Conclusion

This project demonstrates an end-to-end AWS DevOps workflow covering infrastructure provisioning, container delivery, security controls, monitoring, and recovery procedures.