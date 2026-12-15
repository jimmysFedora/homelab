variable "technitium_api_token" {
  type      = string
  sensitive = true
}

variable "state_passphrase" {
  description = "OpenTofu state encryption passphrase (min 16 chars)"
  type        = string
  sensitive   = true
}
