# Deployment Workflow

```mermaid
flowchart TD
    A[Developer] --> B[GitHub Repository]
    B --> C[GitHub Actions]
    C --> D[Run Pytest]
    D --> E[Build Docker Image]
    E --> F[Security Scanning]
    F --> G[Amazon ECR]
    G --> H[AWS Systems Manager]
    H --> I[EC2 Application]
    I --> J[Health Verification]
    J --> K[CloudWatch Monitoring]
    J --> L[Rollback if Verification Fails]

Workflow Explanation

The developer pushes application changes to GitHub.
GitHub Actions validates the application and builds a Docker image.
After successful security checks, the image is published to ECR.
AWS Systems Manager triggers deployment on the EC2 instance.
The deployment is verified through application health checks.
CloudWatch provides operational visibility.
A failed deployment triggers the documented rollback procedure.
