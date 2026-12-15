terraform {
  required_version = ">= v1.15.5"

  required_providers {
    garage = {
      source  = "jkossis/garage"
      version = "1.0.5"
    }
    bitwarden-secrets = {
      source  = "bitwarden/bitwarden-secrets"
      version = "1.0.1"
    }
  }
}

provider "garage" {
  token    = var.token
  endpoint = "http://192.168.1.130:30190"
}

provider "bitwarden-secrets" {
  api_url         = "https://api.bitwarden.com"
  identity_url    = "https://identity.bitwarden.com"
  access_token    = var.bws_access_token
  organization_id = "597896d6-2bee-4b2d-8057-b3ea00fac3b3"
}
