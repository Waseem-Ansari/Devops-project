data "aws_caller_identity" "current" {}

locals {
  common_tags = merge(var.tags, {
    Project     = "aws-enterprise-devops-platform"
    Environment = var.environment
    ManagedBy   = "Terraform"
  })
}

module "network" {
  source = "../../modules/network"

  name_prefix = var.name_prefix
  vpc_cidr    = var.vpc_cidr

  public_subnet_cidrs  = var.public_subnet_cidrs
  private_subnet_cidrs = var.private_subnet_cidrs

  tags = local.common_tags
}

module "security" {
  source = "../../modules/security"

  project_name = "remote-devops-flagship"
  environment  = "dev"

  # Reuse the VPC created on Day 5.
  vpc_id = module.network.vpc_id
}

module "compute" {
  source = "../../modules/compute"

  project_name = "remote-devops-flagship"
  environment  = "dev"

  instance_type = "t3.micro"

  # Reuse the first public subnet created on Day 5.
  public_subnet_id = module.network.public_subnet_ids[0]

  security_group_id = module.security.ec2_security_group_id

  iam_instance_profile_name = module.security.ec2_iam_instance_profile_name
}


module "ecr" {
  source = "../../modules/ecr"

  repository_name = "remote-devops-flagship"
  project_name    = "remote-devops-flagship"
  environment     = "dev"
}


module "github_oidc" {
  source = "../../modules/github-oidc"

  project_name = "remote-devops-flagship"
  aws_region   = "ap-southeast-2"

  aws_account_id = data.aws_caller_identity.current.account_id

  github_oidc_provider_arn = "arn:aws:iam::862902859175:oidc-provider/token.actions.githubusercontent.com"

  # The GitHub repository is the parent repository,
  # not the remote-devops-flagship subdirectory.
  github_repository = "Waseem-Ansari/Devops-project"
  github_branch     = "main"
}
