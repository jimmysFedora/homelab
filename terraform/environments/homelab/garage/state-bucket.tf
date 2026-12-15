resource "garage_bucket" "backend" {
  global_alias = "tofu-state"
  max_size     = 1 * 1024 * 1024 * 1024

  lifecycle {
    prevent_destroy = true
  }
}

resource "garage_key" "backend" {
  name = "tofu-state"
}

resource "garage_bucket_permission" "backend" {
  bucket_id     = garage_bucket.backend.id
  access_key_id = garage_key.backend.id
  read          = true
  write         = true
  owner         = false
}

resource "bitwarden-secrets_secret" "backend_access_key_id" {
  key        = "garage-backend-access-key-id"
  value      = garage_key.backend.id
  project_id = local.bws_project_id
  note       = "Managed by tofu: terraform/environments/homelab/garage"
}

resource "bitwarden-secrets_secret" "backend_secret_access_key" {
  key        = "garage-backend-secret-access-key"
  value      = garage_key.backend.secret_access_key
  project_id = local.bws_project_id
  note       = "Managed by tofu: terraform/environments/homelab/garage"
}
