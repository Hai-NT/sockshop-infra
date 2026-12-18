output "terraform_state_bucket" {
  description = "GCS bucket for Terraform remote state"
  value       = google_storage_bucket.terraform_state.name
}
