# Terraform Remote State Architecture — Day 7

## 1. Overview

Day 7 introduces remote Terraform state management using Amazon S3.

Terraform state stores information about infrastructure managed by Terraform. Keeping state only on a developer's local machine creates risks when working across multiple machines or collaborating with other engineers.

This implementation moves the development environment's Terraform state into an S3 bucket.

## 2. Architecture

```text
              Developer / CI Pipeline
                       |
                  Terraform CLI
                       |
                  S3 Backend
                       |
               AWS S3 Bucket
                       |
             Terraform State File
                       |
             State Lock File (.tflock)
                       |
               State Versioning
```

## 3. S3 Backend Configuration

The S3 bucket provides:

- Centralized Terraform state storage.
- Bucket versioning.
- Server-side encryption.
- Public access blocking.
- Native Terraform state locking.

The backend configuration uses:

```hcl
terraform {
  backend "s3" {
    bucket       = "BUCKET_NAME"
    key          = "remote-devops-flagship/dev/terraform.tfstate"
    region       = "ap-south-1"
    encrypt      = true
    use_lockfile = true
  }
}
```

Replace the bucket placeholder with the actual bucket name created in AWS.

## 4. State Locking

Terraform uses the S3 native lock file mechanism through:

```hcl
use_lockfile = true
```

This creates a lock object alongside the state file while Terraform performs operations.

The lock prevents multiple Terraform operations from modifying the same state simultaneously.

**Note:** Native S3 lock files are supported by Terraform 1.10 and later. DynamoDB-based locking is deprecated for the S3 backend.

## 5. S3 Security Configuration

The S3 bucket should have:

- Versioning enabled.
- Server-side encryption enabled.
- Public access blocked.
- Restricted IAM access.
- No public bucket policy.

Terraform state can contain sensitive infrastructure information. It must not be committed to GitHub.

## 6. Terraform Structure

```text
infra/terraform/
├── environments/
│   └── dev/
│       ├── backend.tf
│       ├── main.tf
│       ├── outputs.tf
│       └── variables.tf
└── modules/
    ├── network/
    ├── security/
    └── compute/
```

## 7. State Migration

Before migrating local state to S3, create a secure backup:

```bash
mkdir -p "$HOME/terraform-backups"

terraform state pull \
  > "$HOME/terraform-backups/dev-before-s3.tfstate"

chmod 600 "$HOME/terraform-backups/dev-before-s3.tfstate"
```

Initialize the S3 backend and migrate existing state:

```bash
terraform init -migrate-state
```

Review the migration prompt and confirm only after verifying the destination bucket and key.

## 8. Validation

Check Terraform state:

```bash
terraform state list
```

Check the plan:

```bash
terraform plan
```

Check the S3 state object:

```bash
aws s3 ls \
  s3://REPLACE_WITH_YOUR_ACTUAL_BUCKET_NAME/remote-devops-flagship/dev/
```

Inspect the state object's metadata:

```bash
aws s3api head-object \
  --bucket REPLACE_WITH_YOUR_ACTUAL_BUCKET_NAME \
  --key remote-devops-flagship/dev/terraform.tfstate
```

Check bucket versioning:

```bash
aws s3api get-bucket-versioning \
  --bucket REPLACE_WITH_YOUR_ACTUAL_BUCKET_NAME
```

Check public access block:

```bash
aws s3api get-public-access-block \
  --bucket REPLACE_WITH_YOUR_ACTUAL_BUCKET_NAME
```

## 9. IAM Permissions

The Terraform execution identity needs appropriate permissions.

At minimum, the S3 backend requires:

- `s3:ListBucket` on the state bucket.
- `s3:GetObject` and `s3:PutObject` on the state object.
- `s3:GetObject`, `s3:PutObject`, and `s3:DeleteObject` on the `.tflock` object.

The permissions should be scoped to the required bucket and object paths.

## 10. Git Security

Terraform state and local working files must be excluded from Git.

Recommended `.gitignore` entries:

```gitignore
.terraform/
*.tfstate
*.tfstate.*
*.tfplan
*.tfvars
```

Do not ignore `.terraform.lock.hcl`. Commit this dependency lock file.

Never commit state backups or credentials.

## 11. Cost Considerations

S3 storage, requests, and retained object versions may incur charges. Review old versions and lifecycle policies periodically.

## 12. Outcome

Day 7 establishes centralized Terraform state storage with versioning, encryption, and native state locking.

This improves collaboration, protects state history, and prepares the infrastructure for more reliable automation.