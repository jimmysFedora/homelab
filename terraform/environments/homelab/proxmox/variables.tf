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

variable "proxmox_api_url_demo" {
  type = string
}

variable "proxmox_api_token_id_demo" {
  type = string
}

variable "proxmox_api_token_demo" {
  type = string
}

variable "tailscale_lxc_password" {
  description = "Password for Tailscale LXC"
  type        = string
  sensitive   = true
}

variable "technitium_lxc_password" {
  description = "Password for Technitium LXC"
  type        = string
  sensitive   = true
}

variable "docker_nv_1_password" {
  description = "Password for docker-nv-1 VM"
  type        = string
  sensitive   = true
}

variable "docker_nv_1_ssh_key" {
  description = "SSH key for docker-nv-1 VM"
  type        = string
  sensitive   = true
}

variable "docker_prod_1_password" {
  description = "Password for docker-prod-1 VM"
  type        = string
  sensitive   = true
}

variable "docker_prod_1_ssh_key" {
  description = "SSH key for docker-prod-1 VM"
  type        = string
  sensitive   = true
}

variable "state_passphrase" {
  description = "OpenTofu state encryption passphrase (min 16 chars)"
  type        = string
  sensitive   = true
}
