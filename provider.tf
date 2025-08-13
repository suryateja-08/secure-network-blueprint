# This block configures Terraform itself and the required provider.
terraform {
  required_providers {
    google = {
      source  = "hashicorp/google"
      version = ">= 4.50.0"
    }
  }


  backend "gcs" {
    bucket  = "your-terraform-state-bucket-01" 
    prefix  = "terraform/state"
  }
}

# This block configures the Google Cloud provider with your project details.
provider "google" {
  project = var.project_id
  region  = var.region
  zone    = var.zone
}