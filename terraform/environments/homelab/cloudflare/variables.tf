variable "cloudflare_zone_id" {
  type    = string
  default = "2e1d8fcf46ffb97701bd6fb7e40f02c9"
}

variable "cloudflare_api_token" {
  type = string
}

variable "state_passphrase" {
  description = "OpenTofu state encryption passphrase (min 16 chars)"
  type        = string
  sensitive   = true
}
