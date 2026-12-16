terraform {
  backend "s3" {
    bucket = "tofu-state"
    key    = "homelab/technitium/terraform.tfstate"
  }

  encryption {
    # method "unencrypted" "migrate" {}

    key_provider "pbkdf2" "main" {
      passphrase = var.state_passphrase
    }

    method "aes_gcm" "main" {
      keys = key_provider.pbkdf2.main
    }

    state {
      method = method.aes_gcm.main
      # fallback {
      #   method = method.unencrypted.migrate
      # }
      enforced = true
    }
  }
}
