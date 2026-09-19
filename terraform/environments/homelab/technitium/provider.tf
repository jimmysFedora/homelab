terraform {
  required_providers {
    technitium = {
      source  = "registry.terraform.io/bartei/technitium"
      version = "1.0.1"
    }
  }
}

provider "technitium" {
  server_url = "https://technitium.mistyfumes.dev"
  api_token  = var.technitium_api_token
}
