terraform {
  backend "gcs" {
    bucket  = "bucket-ella-tfstate-12345"
    prefix  = "terraform/state"
  }
}