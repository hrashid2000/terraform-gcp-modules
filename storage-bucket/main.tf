resource "google_storage_bucket" "static-site" {
  name                     = var.bucket_name
  location                 = var.location
  project                  = var.project_id
  public_access_prevention = "enforced"
  versioning {
    enabled = true
  }
}
