variable "proxmox_api_url" {
  type = string
}

variable "proxmox_api_token_id" {
  type = string
}

variable "proxmox_api_token" {
  type = string
}

variable "proxmox_api_url_router" {
  type = string
}

variable "proxmox_api_token_id_router" {
  type = string
}

variable "proxmox_api_token_router" {
  type = string
}

variable "technitium_lxc_password" {
  description = "Password for Technitium LXC"
  type        = string
  sensitive   = true
}

variable "state_passphrase" {
  description = "OpenTofu state encryption passphrase (min 16 chars)"
  type        = string
  sensitive   = true
}
