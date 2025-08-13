variable "project_id" {
  description = "The project ID for your GCP project."
  type        = string
  default     = "clean-carrier-468106-k1" # <-- CHANGE THIS
}

variable "region" {
  description = "The region to deploy resources into."
  type        = string
  default     = "us-central1"
}

variable "zone" {
  description = "The zone to deploy resources into."
  type        = string
  default     = "us-central1-a"
}