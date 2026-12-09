# Enterprise AWS DevOps Platform

## 1. Project Objective

Build, deploy, secure and monitor a containerized Flask application
using AWS, Terraform, Docker and automated CI/CD.

## 2. Application Stack

- Python
- Flask
- Gunicorn
- Pytest

## 3. Source Control

- Git
- GitHub

## 4. Containerization

- Docker
- Multi-stage builds
- Non-root container user
- Container health checks
- Image optimization

## 5. CI/CD

- GitHub Actions
- Jenkins
- Automated tests
- Docker image build and publishing
- Deployment verification

## 6. AWS Infrastructure

- VPC
- Public and private subnets
- Internet Gateway
- NAT Gateway (subject to cost review)
- Application Load Balancer
- EC2
- IAM
- Amazon ECR
- AWS Systems Manager
- Amazon CloudWatch

## 7. Infrastructure as Code

- Terraform
- Reusable modules
- Separate development and production environments
- Remote state with secure state storage and locking

## 8. Security

- GitHub OIDC authentication
- IAM least privilege
- No hardcoded AWS credentials
- Trivy image scanning
- Dependency vulnerability checks
- Secure secrets management

## 9. Deployment Workflow

1. Developer pushes code to GitHub.
2. CI pipeline runs automated tests.
3. Docker image is built.
4. Security and quality checks execute.
5. Image is pushed to Amazon ECR.
6. Deployment is triggered using AWS Systems Manager.
7. Application health is verified.
8. Rollback is performed if deployment verification fails.

## 10. Monitoring and Reliability

- Application logs
- Infrastructure metrics
- CloudWatch alarms
- Health checks
- Incident runbooks
- Deployment failure investigation

## 11. Environments

- Development
- Production

## 12. Cost and Security Guardrails

- No AWS resources are created during initial repository preparation.
- Review estimated Terraform costs before applying infrastructure.
- Avoid committing credentials, private keys or secret values.
- Use least-privilege IAM permissions.
- Remove temporary resources after experiments.

## 13. Project Status

Day 1: Repository preparation and architecture documentation.
Day 2: Multi-stage Dockerfile implemented.
Day 3: GitHub Actions Workflow YAML created.
