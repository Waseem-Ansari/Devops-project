# Project Operations Runbook

## Purpose

This document explains how to operate, validate, and clean up the Enterprise AWS DevOps Platform.

## 1. Terraform Operations

Navigate to:

`infra/terraform/environments/dev`

Check configuration:

```bash
terraform fmt -check -recursive ../../
terraform validate
terraform plan
```

Review every proposed infrastructure change before applying.

Apply:

```bash
terraform apply
```

## 2. Infrastructure State

Check state-managed resources:

```bash
terraform state list
```

Never manually delete the S3 backend or lock files.

Use Terraform to manage state-owned infrastructure.

## 3. Application Deployment

Use the repository's GitHub Actions deployment workflow.

Verify:
- GitHub OIDC authentication.
- ECR image publication.
- SSM command status.
- Container status.
- Application health response.

## 4. Container Troubleshooting

```bash
docker ps -a
docker images
docker logs --tail 100 <container_name>
```

## 5. Systems Manager Troubleshooting

Verify the EC2 instance is registered as a managed node.

Inspect individual SSM command invocations, output, and error details.

A successful command status must be accompanied by application-level validation.

## 6. Monitoring

Review CloudWatch:
- CPU metrics.
- Memory metrics.
- Disk metrics.
- Application log group.
- System log group.
- Alarm configuration.

## 7. Rollback

Follow:

`docs/runbooks/deployment-rollback-runbook.md`

Use a previously verified ECR image.

## 8. Cost Cleanup

When the environment is no longer needed:

1. Save all project evidence.
2. Remove temporary CloudWatch alarms if not required.
3. Review the targeted Terraform destruction plan.
4. Destroy only temporary compute resources where appropriate.
5. Preserve the remote S3 state backend.
6. Preserve reusable ECR images and repository.
7. Review CloudWatch log retention and storage costs.

Never run a full Terraform destroy without reviewing exactly which resources it will delete.
