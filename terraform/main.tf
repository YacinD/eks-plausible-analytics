
module "vpc" {
  source = "./modules/VPC"

  project_name = var.project_name
  vpc_cidr     = var.vpc_cidr
}

module "iam" {
  source = "./modules/IAM"

  project_name      = var.project_name
  github_repository = var.github_repository
  aws_region        = var.aws_region
}

module "security" {
  source = "./modules/Security"

  vpc_id = module.vpc.vpc_id
}

module "eks" {
  source = "./modules/EKS"

  project_name              = var.project_name
  kubernetes_version        = var.kubernetes_version
  subnet_ids                = module.vpc.private_subnet_ids
  cluster_role_arn          = module.iam.eks_cluster_role_arn
  node_role_arn             = module.iam.eks_node_role_arn
  node_instance_types       = var.node_instance_types
  desired_size              = var.desired_size
  min_size                  = var.min_size
  max_size                  = var.max_size
  cluster_security_group_id = module.security.cluster_security_group_id
  node_security_group_id    = module.security.node_security_group_id
  ebs_csi_role_arn          = module.iam.ebs_csi_role_arn

  depends_on = [module.iam]
}

module "ecr" {
  source = "./modules/ECR"

  project_name = var.project_name
}

module "rds" {
  source = "./modules/RDS"

  project_name           = var.project_name
  vpc_id                 = module.vpc.vpc_id
  private_subnet_ids     = module.vpc.private_subnet_ids
  node_security_group_id = module.security.node_security_group_id

  tags = {
    Project     = var.project_name
    Owner       = var.owner
    Environment = var.environment
    ManagedBy   = "Terraform"
  }
}
