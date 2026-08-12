data "authentik_flow" "default-authorization-flow" {
  slug = "default-provider-authorization-explicit-consent"
}

data "authentik_flow" "default-invalidation-flow" {
  slug = "default-provider-invalidation-flow"
}

data "authentik_certificate_key_pair" "default" {
  name = "authentik Self-signed Certificate"
}

resource "authentik_provider_oauth2" "proxmox-ve" {
  name               = "Provider for Proxmox-VE"
  client_id          = var.authentik_proxmox_client_id
  authorization_flow = data.authentik_flow.default-authorization-flow.id
  invalidation_flow  = data.authentik_flow.default-invalidation-flow.id
  allowed_redirect_uris = [
    {
      matching_mode = "strict",
      url           = "https://prx-nv-1.mistyfumes.dev",
    },
    {
      matching_mode = "strict",
      url           = "https://prx-router-1.mistyfumes.dev",
    },
    {
      matching_mode = "strict",
      url           = "https://prx-backup-1.mistyfumes.dev",
    },
    {
      matching_mode = "strict",
      url           = "https://prx-demo-1.mistyfumes.dev",
    },
  ]

  signing_key = data.authentik_certificate_key_pair.default.id

  sub_mode = "user_email"

  property_mappings = [
    "7c5786c6-b80e-4cb0-9d8f-78cd7dd9086d",
    "3202a1a3-e6dd-49e8-89a4-57c5716f16c7",
    "04d2b2f3-9d74-4365-9f16-91eeb8dcbbe0",
  ]
}

resource "authentik_application" "proxmox-ve" {
  name              = "Proxmox-VE"
  slug              = "proxmox-ve"
  protocol_provider = authentik_provider_oauth2.proxmox-ve.id
}