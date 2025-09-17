// GCP stack entry - extend per week (networks, logging, org policy, etc.)
terraform {
  required_providers { google = { source = "hashicorp/google" } }
}
provider "google" {
  project = var.project_id
  region  = var.region
}

variable "project_id" {}
variable "region" { default = "us-central1" }
variable "project_prefix" {}

module "logs_bucket" {
  source = "../modules/storage_bucket/gcp"
  name   = "${var.project_prefix}-logs"
  labels = { project = var.project_prefix, env = "lab" }
}

