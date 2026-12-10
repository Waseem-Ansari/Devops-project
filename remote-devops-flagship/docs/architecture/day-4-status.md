
# Day 4 - Jenkins CI/CD Architecture

## 1. Objective

The objective of Day 4 is to implement a Jenkins-based CI/CD pipeline for the Enterprise AWS DevOps Platform.

Jenkins provides an additional CI/CD automation system alongside GitHub Actions.

The pipeline automates application source checkout, automated testing, Docker image creation, and application smoke testing.

## 2. Architecture

Developer
   |
   v
GitHub Repository
   |
   v
Jenkins Controller
   |
   v
Jenkins Pipeline (Jenkinsfile)
   |
   +--> Checkout Source Code
   |
   +--> Python Tests
   |
   +--> Docker Image Build
   |
   +--> Application Smoke Test
   |
   +--> Cleanup
   |
   v
Pipeline Result

## 3. Jenkins Configuration

Jenkins is configured using Docker.

Configuration directory:

ci/jenkins/

Pipeline definition:

Jenkinsfile

The Jenkins controller provides the interface for managing and executing pipeline jobs.

## 4. Pipeline Stages

### Stage 1 - Checkout

- Retrieves source code from the GitHub repository.
- Prepares the workspace for pipeline execution.

### Stage 2 - Python Tests

- Executes automated Python tests.
- Validates application functionality.
- Detects application-level issues before image creation.

### Stage 3 - Docker Build

- Builds the application Docker image.
- Uses the project's Dockerfile.
- Validates the Docker build process.

### Stage 4 - Application Smoke Test

- Starts the containerized application.
- Checks application availability.
- Validates the health endpoint.
- Confirms that the application responds successfully.

### Stage 5 - Cleanup

- Removes temporary containers and resources created during pipeline execution.
- Keeps the execution environment clean.

## 5. Quality Gates

The pipeline should not be considered successful unless:

- Git checkout succeeds.
- Python tests pass.
- Docker image builds successfully.
- Application container starts.
- Smoke tests pass.
- Jenkins reports a successful pipeline execution.

## 6. Security Considerations

- Jenkins access must be protected with authentication.
- Credentials should be managed through Jenkins Credentials.
- Docker socket access must be treated as privileged host-level access.
- Jenkins should not be exposed publicly without appropriate security controls.
- Production environments should use isolated build agents and least-privilege permissions.

The current Docker socket-based configuration is a controlled learning-lab implementation, not a production-hardened Jenkins architecture.

## 7. GitHub Actions vs Jenkins

| Feature | GitHub Actions | Jenkins |
|---|---|---|
| Platform | GitHub-hosted automation | Self-managed automation |
| Pipeline | YAML workflow | Jenkinsfile |
| Execution | GitHub runners | Jenkins controller/agents |
| Docker build | Supported | Supported |
| Testing | Automated | Automated |
| Extensibility | Actions ecosystem | Plugins |

Both pipelines demonstrate different approaches to CI/CD automation.

## 8. Deployment Status

Day 4 focuses on CI/CD pipeline implementation and validation.

AWS infrastructure provisioning and application deployment are handled in subsequent project stages.

## 9. Expected Outcome

A successful Jenkins pipeline should:

- Complete all configured stages.
- Pass automated tests.
- Build the Docker image.
- Start the application container.
- Pass the application smoke test.
- Report SUCCESS in Jenkins.

## 10. Next Stage

Day 5 - Terraform AWS Network Foundation.
