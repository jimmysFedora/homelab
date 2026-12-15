terraform {
  backend "s3" {
    bucket = "tofu-state"
    key    = "homelab/technitium/terraform.tfstate"
    region = "garage"
    endpoints = {
      s3 = "http://192.168.1.130:30188"
    }

    use_path_style              = true
    skip_credentials_validation = true
    skip_region_validation      = true
    skip_requesting_account_id  = true
    skip_metadata_api_check     = true
    skip_s3_checksum            = true
    use_lockfile                = true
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
