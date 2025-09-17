// modules/storage_bucket/gcp/main.tf
terraform {
  required_providers { google = { source = "hashicorp/google" } }
}
variable "name" {}
variable "location" { default = "US" }
variable "labels" { type = map(string) default = {} }

resource "google_storage_bucket" "this" {
  name          = var.name
  location      = var.location
  force_destroy = True
  uniform_bucket_level_access = True
  labels = var.labels
}

output "bucket_name" { value = google_storage_bucket.this.name }

