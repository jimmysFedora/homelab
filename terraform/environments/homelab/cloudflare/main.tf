resource "cloudflare_dns_record" "pangolin_vps" {
  zone_id = var.cloudflare_zone_id
  name    = "mistyfumes.dev"
  ttl     = 1
  type    = "A"
  comment = "Pangolin Proxy on 107.175.172.24"
  content = "107.175.172.24"
  proxied = false
}

resource "cloudflare_dns_record" "pangolin_vps_api" {
  zone_id = var.cloudflare_zone_id
  name    = "api.mistyfumes.dev"
  ttl     = 1
  type    = "A"
  comment = "Pangolin Proxy Integration API on 107.175.172.24"
  content = "107.175.172.24"
  proxied = false
}

resource "cloudflare_dns_record" "wildcard" {
  zone_id = var.cloudflare_zone_id
  name    = "*"
  ttl     = 1
  type    = "CNAME"
  comment = "Wildcard rewrite"
  content = "mistyfumes.dev"
  proxied = false
}

resource "cloudflare_dns_record" "srv_minecraft" {
  zone_id = var.cloudflare_zone_id
  name    = "_mc._tcp.mistyfumes.dev"
  ttl     = 1
  type    = "SRV"
  comment = "SRV rewrite for Minecraft"
  data = {
    port     = 25565
    priority = 0
    target   = "mistyfumes.dev"
    weight   = 5
  }
  priority = 0
  proxied  = false
}
