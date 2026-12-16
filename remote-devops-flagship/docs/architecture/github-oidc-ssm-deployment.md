# GitHub OIDC and SSM Deployment Architecture — Day 9

## 1. Overview

Day 9 connects GitHub Actions to AWS using OpenID Connect and deploys the application to EC2 through AWS Systems Manager.

The implementation avoids storing permanent AWS access keys in GitHub.

## 2. Architecture

```text
GitHub Repository
       |
GitHub Actions
       |
GitHub OIDC Token
       |
AWS IAM Trust Policy
       |
Temporary AWS Credentials
       |
Amazon ECR
       |
Docker Image
       |
AWS Systems Manager Run Command
       |
EC2 Instance
       |
Docker Container
       |
Application Health Check
```

## 3. Authentication

GitHub Actions obtains an OIDC token and exchanges it for temporary AWS credentials through an IAM role.

The trust policy restricts access to the specified GitHub repository and branch.

## 4. IAM Components

### GitHub deployment role

The role permits the workflow to:

- Authenticate to ECR.
- Push application images to the project repository.
- Invoke SSM Run Command on tagged project EC2 instances.
- Retrieve command execution results.

### EC2 instance role

The EC2 role permits the instance to:

- Register with AWS Systems Manager.
- Pull application images from ECR.

## 5. Deployment Workflow

The workflow performs:

1. Source checkout.
2. AWS OIDC authentication.
3. AWS identity verification.
4. ECR authentication.
5. Docker image build.
6. SHA-based image tagging.
7. ECR image push.
8. SSM deployment command.
9. Container health verification.

## 6. Security Controls

- No permanent AWS keys in GitHub.
- Short-lived OIDC credentials.
- Repository and branch-restricted trust policy.
- Scoped ECR repository permissions.
- EC2 target selection using project and environment tags.
- No inbound SSH access.
- SSM-based deployment.
- Image tags based on Git commit SHA.

## 7. Validation

- GitHub Actions workflow success.
- AWS identity verification.
- Successful ECR push.
- Successful SSM command.
- Successful Docker container startup.
- Application health endpoint returns success.

## 8. Outcome

GitHub Actions can securely publish the application image to ECR and deploy it to the development EC2 instance through AWS Systems Manager.