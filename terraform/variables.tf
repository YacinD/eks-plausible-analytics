
variable "project_name" {
  type    = string
  default = "eks-plausible-analytics"
}

variable "aws_region" {
  type    = string
  default = "eu-west-2"
}

variable "owner" {
  type    = string
  default = "Yacin Djama"
}

variable "environment" {
  type    = string
  default = "prod"
}

variable "vpc_cidr" {
  type    = string
  default = "10.0.0.0/16"
}

variable "kubernetes_version" {
  type    = string
  default = "1.35"
}

variable "node_instance_types" {
  type    = list(string)
  default = ["t3.small"]
}

variable "desired_size" {
  type    = number
  default = 2
}

variable "min_size" {
  type    = number
  default = 2
}

variable "max_size" {
  type    = number
  default = 3
}

variable "github_repository" {
  type    = string
  default = "YacinD/eks-plausible-analytics"
}
