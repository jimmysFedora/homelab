terraform {
  required_version = ">= v1.15.5"

  required_providers {
    authentik = {
      source  = "goauthentik/authentik"
      version = "2025.12.1"
    }
  }
}

provider "authentik" {
  # Configuration options
  url   = "https://authentik.mistyfumes.dev"
  token = var.authentik_master_token
  # Optionally set insecure to ignore TLS Certificates
  # insecure = true
  # Optionally add extra headers
  # headers {
  #   X-my-header = "foo"
  # }  
}