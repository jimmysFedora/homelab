terraform {
  required_version = ">= v1.15.5"

  required_providers {
    proxmox = {
      source  = "Telmate/proxmox"
      version = "3.0.2-rc10"
    }
  }
}

provider "proxmox" {
  pm_api_url          = var.proxmox_api_url
  pm_api_token_id     = var.proxmox_api_token_id
  pm_api_token_secret = var.proxmox_api_token
  pm_tls_insecure     = true
}

provider "proxmox" {
  alias               = "mistyfff"
  pm_api_url          = var.proxmox_api_url_router
  pm_api_token_id     = var.proxmox_api_token_id_router
  pm_api_token_secret = var.proxmox_api_token_router
  pm_tls_insecure     = true
}

provider "proxmox" {
  alias               = "demo"
  pm_api_url          = var.proxmox_api_url_demo
  pm_api_token_id     = var.proxmox_api_token_id_demo
  pm_api_token_secret = var.proxmox_api_token_demo
  pm_tls_insecure     = true
}
