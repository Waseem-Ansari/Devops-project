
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
