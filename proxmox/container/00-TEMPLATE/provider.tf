provider "proxmox" {
  endpoint  = var.proxmox_endpoint
  api_token = var.use_token ? var.api_token : null
  username  = var.use_token ? null : var.proxmox_username
  password  = var.use_token ? null : var.proxmox_password

  insecure = true
  ssh {
    agent       = false
    username    = "root"
    private_key = file("~/.ssh/id_ed25519")
  }
}

provider "vault" {
  address          = "http://10.0.0.113:8200"
  skip_child_token = true

  auth_login {
    path = "auth/approle/login"

  }
}