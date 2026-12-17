# Deployment Rollback Runbook — Day 13

## Purpose

Restore the previous working application image when a new release fails validation.

## Deployment Architecture

GitHub Actions builds and publishes immutable Docker image tags to Amazon ECR.

AWS Systems Manager Run Command deploys the selected image to the EC2 instance.

The application exposes health and version endpoints.

## Prerequisites

- EC2 is registered with Systems Manager.
- ECR repository is accessible.
- Previous image tag exists in ECR.
- EC2 IAM role has ECR pull permissions.
- Deployment command and container configuration are available.
- Application health endpoint is known.

## Rollback Procedure

1. Identify the currently running container and image.
2. Identify the previous known-good ECR image tag.
3. Pull the previous image before stopping the running container.
4. Start the previous version using the verified deployment configuration.
5. Check container status and application logs.
6. Validate the health endpoint.
7. Validate the version endpoint.
8. Retire the failed container only after recovery is confirmed.


## Recovery Limitations

The single-container deployment may experience brief downtime during replacement.

Rollback restores the application image, not necessarily database changes or external state.

## Completion Criteria

- [ ] Previous image identified.
- [ ] ECR image availability verified.
- [ ] Safe failure simulation performed.
- [ ] Previous version restored.
- [ ] Health endpoint verified.
- [ ] Version endpoint verified.
- [ ] Logs and evidence saved.
- [ ] Runbook committed and pushed.