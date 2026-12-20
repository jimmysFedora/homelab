# Velero's single backup bucket (all namespaces, Kopia file-system backups).
# Same shape as state-bucket.tf; read by the velero-s3 ExternalSecret in
# infrastructure/controllers/production/velero/.
resource "garage_bucket" "velero" {
  global_alias = "velero"
  max_size     = 200 * 1024 * 1024 * 1024
}

resource "garage_key" "velero" {
  name = "velero"
}

resource "garage_bucket_permission" "velero" {
  bucket_id     = garage_bucket.velero.id
  access_key_id = garage_key.velero.id
  read          = true
  write         = true
  owner         = false
}

resource "bitwarden-secrets_secret" "velero_access_key_id" {
  key        = "garage-velero-access-key-id"
  value      = garage_key.velero.id
  project_id = local.bws_project_id
  note       = "Managed by tofu: terraform/environments/homelab/garage"
}

resource "bitwarden-secrets_secret" "velero_secret_access_key" {
  key        = "garage-velero-secret-access-key"
  value      = garage_key.velero.secret_access_key
  project_id = local.bws_project_id
  note       = "Managed by tofu: terraform/environments/homelab/garage"
}
