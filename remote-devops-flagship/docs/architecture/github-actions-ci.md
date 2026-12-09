# GitHub Actions CI Pipeline

## Objective
Automate application testing and Docker image validation
whenever code is pushed to GitHub or a pull request is opened.

## Workflow
.github/workflows/remote-devops-flagship-CI.yml

## Triggers
- Push
- Pull request

## Job 1: Python Tests
- Checkout source code
- Setup Python 3.12
- Install dependencies
- Compile Python files
- Execute Pytest
- Upload JUnit test report

## Job 2: Docker Build and Smoke Test
- Depends on successful Python tests
- Build Docker image
- Inspect image
- Start application container
- Verify /health
- Verify / and /version
- Display logs
- Cleanup test container

## Security
- Workflow token has contents: read permission.
- No AWS credentials are used.
- No secrets are required for this CI workflow.

## Quality Gate
Docker build and smoke testing execute only after
the Python test job succeeds.

