
terraform {
  backend "s3" {
    bucket       = "eks-plausible-analytics-terraform-state-yacin"
    key          = "eks-plausible-analytics/prod/terraform.tfstate"
    region       = "eu-west-2"
    encrypt      = true
    use_lockfile = true
  }
}
