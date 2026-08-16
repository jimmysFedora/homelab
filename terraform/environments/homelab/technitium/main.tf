# Do not declare this while the zone already exists and is not in Terraform state.
# resource "technitium_zone" "primary" {
#   name = "mistyfumes.dev"
#   type = "Primary"
# }

resource "technitium_record" "wildcard" {
  zone      = "mistyfumes.dev"
  name      = "*.mistyfumes.dev"
  type      = "A"
  value     = "192.168.1.133"
  ttl       = 3600
  overwrite = false
}

resource "technitium_record" "dev_wildcard" {
  zone      = "mistyfumes.dev"
  name      = "*.dev.mistyfumes.dev"
  type      = "A"
  value     = "192.168.1.133"
  ttl       = 3600
  overwrite = false
}

resource "technitium_record" "staging_wildcard" {
  zone      = "mistyfumes.dev"
  name      = "*.staging.mistyfumes.dev"
  type      = "A"
  value     = "192.168.1.133"
  ttl       = 3600
  overwrite = false
}

resource "technitium_record" "pangolin_api" {
  zone      = "mistyfumes.dev"
  name      = "api.mistyfumes.dev"
  type      = "A"
  value     = "107.175.172.24"
  ttl       = 3600
  overwrite = false
}

resource "technitium_record" "beszel" {
  zone      = "mistyfumes.dev"
  name      = "beszel.mistyfumes.dev"
  type      = "A"
  value     = "192.168.1.213"
  ttl       = 3600
  overwrite = false
}

resource "technitium_record" "minecraft" {
  zone      = "mistyfumes.dev"
  name      = "minecraft.mistyfumes.dev"
  type      = "A"
  value     = "192.168.1.213"
  ttl       = 3600
  overwrite = false
}

resource "technitium_record" "paperless_ngx" {
  zone      = "mistyfumes.dev"
  name      = "paperless-ngx.mistyfumes.dev"
  type      = "A"
  value     = "192.168.1.213"
  ttl       = 3600
  overwrite = false
}

resource "technitium_record" "pangolin" {
  zone      = "mistyfumes.dev"
  name      = "pangolin.mistyfumes.dev"
  type      = "A"
  value     = "107.175.172.24"
  ttl       = 3600
  overwrite = false
}

resource "technitium_allowed_zones" "trusted" {
  domains = [
    "vortex.data.microsoft.com",
    "subaruxvforum.com",
  ]
}

resource "technitium_server_settings" "main" {
  dnssec_validation = true
  recursion         = "AllowOnlyForPrivateNetworks"
  randomize_name    = false

  log_queries  = false
  logging_type = "File"

  forwarders = [
    "https://cloudflare-dns.com/dns-query (1.1.1.1)",
    "https://cloudflare-dns.com/dns-query (1.0.0.1)",
  ]
  forwarder_protocol = "Https"
}