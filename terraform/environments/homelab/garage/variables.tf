variable "token" {
  description = "Garage admin API token"
  type        = string
  sensitive   = true
}

variable "bws_access_token" {
  description = "Bitwarden Secrets Manager machine account token (read/write on the ESO project)"
  type        = string
  sensitive   = true
}

variable "state_passphrase" {
  description = "OpenTofu state encryption passphrase (min 16 chars)"
  type        = string
  sensitive   = true
}
