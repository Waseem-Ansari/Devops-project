# Day 9 — GitHub OIDC and SSM Deployment Status

## Objective

Configure secure GitHub-to-AWS authentication using OIDC and automate EC2 deployment through AWS Systems Manager.

## Implementation Checklist

- [ ] Verify existing GitHub OIDC provider.
- [ ] Create OIDC provider if missing.
- [ ] Verify GitHub repository subject claim.
- [ ] Create GitHub deployment IAM role.
- [ ] Configure repository and branch restrictions.
- [ ] Configure scoped ECR push permissions.
- [ ] Configure SSM deployment permissions.
- [ ] Attach ECR read-only policy to EC2 role.
- [ ] Verify EC2 Project and Environment tags.
- [ ] Integrate GitHub OIDC module into Terraform.
- [ ] Apply and verify IAM configuration.
- [ ] Configure GitHub repository variables.
- [ ] Create repository-root deployment workflow.
- [ ] Verify workflow OIDC authentication.
- [ ] Verify ECR image push.
- [ ] Verify SSM command execution.
- [ ] Verify application container startup.
- [ ] Verify application health endpoint.
- [ ] Update README.


## Security Notes

- Do not store permanent AWS credentials in GitHub.
- Keep the IAM trust policy restricted to the intended repository and branch.
- Keep ECR permissions scoped to the project repository.
- Restrict SSM deployment targets using resource tags.
- Keep the EC2 Security Group free of unnecessary inbound rules.

## Completion Criteria

Day 9 is complete only when the GitHub workflow authenticates through OIDC, publishes an image to ECR, deploys it through SSM, and verifies the application health endpoint.

## Next Stage

**Day 10 — SonarQube and Trivy Security Gates**