# Day 8 — Amazon ECR Status

## Objective

Create a private Amazon ECR repository using Terraform and publish the existing application Docker image.

## Implementation Checklist

- [ ] Review the existVerify the image
  ```
  aws ecr describe-images \
    --repository-name "$ECR_REPOSITORY" \
    --region "$AWS_REGION"
  ```
  Check the tags:
  ```
  aws ecr list-images \
    --repository-name "$ECR_REPOSITORY" \
    --region "$AWS_REGION"
  ```
  You should see the image tagged with your **`sha-...`** value.
  ## **9. Day 8 documentation**
  Create **`docs/architecture/ecr-container-registry-architecture.md`**:
  # Amazon ECR Container Registry Architecture — Day 8
  ## 1. Overview
  Day 8 introduces Amazon Elastic Container Registry (ECR) into the AWS DevOps platform.

  The existing Flask application is packaged into a Docker image and published to a private ECR repository.
  ## 2. Architecture
  ```text
  Flask Application
         |
  Existing Dockerfile
         |
  Docker Image
         |
  Commit SHA Image Tag
         |
  Amazon ECR Private Repository
         |
  EC2 Deployment (Day 9)
  ```
  ## 3. ECR Configuration
  The repository is managed through Terraform and includes:
  - Private repository.
  - Immutable image tags.
  - Image scanning on push.
  - AES256 encryption.
  - Lifecycle policy for image cleanup.
  ## 4. Terraform Structure
  ```text
  infra/terraform/
  ├── modules/
  │   └── ecr/
  │       ├── main.tf
  │       ├── variables.tf
  │       └── outputs.tf
  └── environments/
      └── dev/
          ├── main.tf
          └── outputs.tf
  ```
  ## 5. Image Versioning
  Images are tagged using a Git commit identifier:

  `sha-<commit-short-sha>`

  This supports traceability between application source code and deployed container versions.
  ## 6. Security
  - Private ECR repository.
  - Immutable image tags.
  - Image scanning enabled.
  - Server-side encryption.
  - No AWS access keys stored in the repository.
  ## 7. Validation
  - Terraform validation.
  - Terraform plan and apply.
  - Docker image build.
  - ECR authentication.
  - Docker image push.
  - ECR image listing.
  ## 8. Cost Considerations
  ECR storage and image transfer may incur charges. Lifecycle policies help control unnecessary image retention.
  ## 9. Outcome
  The application image is stored in a private AWS container registry and is ready for secure EC2 deployment in Day 9.

  Create **`docs/architecture/day-8-status.md`**:ing Dockerfile.
- [ ] Confirm the Docker build context.
- [ ] Create ECR Terraform module.
- [ ] Configure immutable image tags.
- [ ] Enable image scanning on push.
- [ ] Configure repository encryption.
- [ ] Configure lifecycle policy.
- [ ] Integrate ECR module into the dev environment.
- [ ] Add Terraform outputs.
- [ ] Run Terraform fmt and validate.
- [ ] Review Terraform plan.
- [ ] Apply ECR infrastructure.
- [ ] Authenticate Docker to ECR.
- [ ] Build application image.
- [ ] Tag image using Git commit SHA.
- [ ] Push image to ECR.
- [ ] Verify image in ECR.
- [ ] Update README.


## Security Notes

- ECR repository must remain private.
- Do not store AWS access keys in GitHub.
- Use immutable SHA-based tags.
- Keep lifecycle rules under review.
- Verify image scanning configuration.

## Completion Criteria

Day 8 is complete when the ECR repository exists and the application image is successfully pushed and verified.

## Next Stage

**Day 9 — GitHub OIDC and Secure EC2 Deployment Using SSM**
