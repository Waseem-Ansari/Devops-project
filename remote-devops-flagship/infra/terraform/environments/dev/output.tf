output "vpc_id" {
  description = "Created VPC ID"
  value       = module.network.vpc_id
}

output "public_subnet_ids" {
  description = "Public subnet IDs"
  value       = module.network.public_subnet_ids
}

output "private_subnet_ids" {
  description = "Private subnet IDs"
  value       = module.network.private_subnet_ids
}

output "ec2_instance_id" {
  description = "Application EC2 instance ID"
  value       = module.compute.instance_id
}

output "ec2_public_ip" {
  description = "Application EC2 public IP"
  value       = module.compute.instance_public_ip
}

output "ec2_iam_role_arn" {
  description = "EC2 Systems Manager IAM role ARN"
  value       = module.security.ec2_iam_role_arn
}

output "ec2_security_group_id" {
  description = "EC2 security group ID"
  value       = module.security.ec2_security_group_id
}


output "ecr_repository_url" {
  description = "Private ECR repository URL"
  value       = module.ecr.repository_url
}

output "ecr_repository_name" {
  description = "ECR repository name"
  value       = module.ecr.repository_name
}

output "ecr_registry_id" {
  description = "AWS registry account ID"
  value       = module.ecr.registry_id
}

output "github_deploy_role_arn" {
  value = module.github_oidc.github_deploy_role_arn
}