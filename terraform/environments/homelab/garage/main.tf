locals {
  # One bucket + key per CNPG cluster, value is the bucket quota in GiB.
  cnpg_buckets = {
    authentik     = 20
    gitea         = 5
    immich        = 20
    kaneo         = 5
    linkwarden    = 5
    paperless-ngx = 5
  }

  # Bitwarden Secrets Manager project that ESO's ClusterSecretStore reads.
  bws_project_id = "68e3c697-4bb9-4af3-8d50-b3ea00fd4ab8"
}

resource "garage_bucket" "cnpg" {
  for_each     = local.cnpg_buckets
  global_alias = "cnpg-${each.key}"
  max_size     = each.value * 1024 * 1024 * 1024
}

resource "garage_key" "cnpg" {
  for_each = local.cnpg_buckets
  name     = "cnpg-${each.key}"
}

resource "garage_bucket_permission" "cnpg" {
  for_each      = local.cnpg_buckets
  bucket_id     = garage_bucket.cnpg[each.key].id
  access_key_id = garage_key.cnpg[each.key].id
  read          = true
  write         = true
  owner         = false
}

resource "bitwarden-secrets_secret" "cnpg_access_key_id" {
  for_each   = local.cnpg_buckets
  key        = "garage-cnpg-${each.key}-access-key-id"
  value      = garage_key.cnpg[each.key].id
  project_id = local.bws_project_id
  note       = "Managed by tofu: terraform/environments/homelab/garage"
}

resource "bitwarden-secrets_secret" "cnpg_secret_access_key" {
  for_each   = local.cnpg_buckets
  key        = "garage-cnpg-${each.key}-secret-access-key"
  value      = garage_key.cnpg[each.key].secret_access_key
  project_id = local.bws_project_id
  note       = "Managed by tofu: terraform/environments/homelab/garage"
}

output "cnpg_access_key_ids" {
  value = { for k, v in garage_key.cnpg : k => v.id }
}

# Bitwarden secret UUIDs, for ExternalSecret remoteRef.key if lookup by name doesn't work.
output "cnpg_bws_secret_ids" {
  value = {
    for k in keys(local.cnpg_buckets) : k => {
      access_key_id_bws_uuid     = bitwarden-secrets_secret.cnpg_access_key_id[k].id
      secret_access_key_bws_uuid = bitwarden-secrets_secret.cnpg_secret_access_key[k].id
    }
  }
}
