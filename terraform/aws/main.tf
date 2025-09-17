// AWS stack entry - extend per week (VPC, IAM, ALB, RDS, etc.)
terraform {
  required_providers { aws = { source = "hashicorp/aws" } }
}
provider "aws" {
  region  = var.region
  profile = var.profile
}

module "logs_bucket" {
  source = "../modules/storage_bucket/aws"
  name   = "${var.project_prefix}-logs-${var.region}"
  tags   = { project = var.project_prefix, env = "lab" }
}

