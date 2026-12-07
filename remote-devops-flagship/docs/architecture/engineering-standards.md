# Engineering Standards

## Git
- Use meaningful commit messages.
- Keep changes small and reviewable.
- Do not commit generated files or secrets.

## Docker
- Prefer small and reproducible images.
- Run the application as a non-root user.
- Use health checks.
- Never bake credentials into images.

## Terraform
- Use reusable modules.
- Separate development and production configurations.
- Review plans before applying changes.
- Protect remote state and restrict access.

## CI/CD
- Run tests before deployment.
- Scan images for vulnerabilities.
- Do not deploy when mandatory checks fail.
- Verify application health after deployment.

## AWS Security
- Apply least-privilege IAM.
- Prefer short-lived OIDC credentials.
- Avoid publicly exposing application instances.
- Review security group rules.

## Operations
- Document incidents and their root causes.
- Maintain deployment and rollback procedures.
- Monitor application health and infrastructure metrics.
