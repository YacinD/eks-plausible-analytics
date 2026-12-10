
output "vpc_id" {
  value = module.vpc.vpc_id
}

output "eks_cluster_name" {
  value = module.eks.cluster_name
}

output "eks_cluster_endpoint" {
  value = module.eks.cluster_endpoint
}

output "ecr_repository_url" {
  value = module.ecr.repository_url
}

output "github_actions_role_arn" {
  value = module.iam.github_actions_role_arn
}

output "ebs_csi_role_arn" {
  value = module.iam.ebs_csi_role_arn
}

output "ebs_csi_addon_arn" {
  value = module.eks.ebs_csi_addon_arn
}

output "rds_endpoint" {
  value = module.rds.endpoint
}

output "rds_address" {
  value = module.rds.address
}

output "rds_database_name" {
  value = module.rds.database_name
}

output "rds_secret_arn" {
  value = module.rds.secret_arn
}

output "rds_security_group_id" {
  value = module.rds.security_group_id
}
