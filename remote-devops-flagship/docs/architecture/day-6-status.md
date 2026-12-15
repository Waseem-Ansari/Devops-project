# Day 6 — AWS Security and Compute Status

## Objective

Provision secure AWS compute infrastructure using Terraform, including EC2, Security Groups, IAM roles, instance profiles, and Systems Manager access.

## Implementation Checklist

- [ ] Create Terraform security module.
- [ ] Create EC2 Security Group.
- [ ] Confirm no inbound SSH rules.
- [ ] Create EC2 IAM role.
- [ ] Attach `AmazonSSMManagedInstanceCore`.
- [ ] Create IAM instance profile.
- [ ] Create Terraform compute module.
- [ ] Configure Amazon Linux 2023 AMI lookup.
- [ ] Provision EC2 instance in the existing Day 5 public subnet.
- [ ] Configure encrypted gp3 root volume.
- [ ] Enforce IMDSv2.
- [ ] Install Docker through user data.
- [ ] Add Terraform outputs.
- [ ] Run Terraform validation.
- [ ] Review Terraform plan.
- [ ] Apply infrastructure.
- [ ] Verify EC2 instance state.
- [ ] Verify SSM connectivity.
- [ ] Verify Docker installation.
- [ ] Verify Security Group inbound rules.

## Terraform Components

| Component | Purpose |
|---|---|
| Security module | Security Group and IAM configuration |
| Compute module | EC2 instance provisioning |
| IAM role | Secure AWS service access |
| Instance profile | Attach IAM role to EC2 |
| SSM | Instance management without SSH |




## Security Notes

- No inbound SSH access should be configured.
- SSM access requires a correctly attached IAM role.
- The instance needs outbound HTTPS connectivity to Systems Manager endpoints.
- IMDSv2 must remain enforced.
- EBS encryption must remain enabled.

## Cost Notes

EC2, EBS, and public IPv4 resources may incur charges. Avoid leaving unused resources running.

## Completion Criteria

Day 6 is complete only after the infrastructure is deployed and the required validation checks have passed.

## Next Stage

**Day 7 — Terraform Remote State Management**

Configure S3 remote state storage, versioning, encryption, and native state locking.