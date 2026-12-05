terraform {
  required_version = ">= v1.15.5"

  required_providers {
    cloudflare = {
      source  = "cloudflare/cloudflare"
      version = "5.30.0"
    }
  }
}

provider "cloudflare" {
  api_token = var.cloudflare_api_token
}
