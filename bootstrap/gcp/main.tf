resource "google_storage_bucket" "terraform_state" {
  name          = "${var.project_id}-tfstate"
  project       = var.project_id
  location      = var.region
  storage_class = "STANDARD"

  uniform_bucket_level_access = true
  public_access_prevention    = "enforced"

  force_destroy = false

  versioning {
    enabled = true
  }

  lifecycle {
    prevent_destroy = true
  }

  lifecycle_rule {
    condition {
      num_newer_versions = 5
      with_state         = "ARCHIVED"
    }

    action {
      type = "Delete"
    }
  }

  labels = {
    project    = "sockshop"
    managed_by = "terraform"
    purpose    = "terraform-state"
  }
}
