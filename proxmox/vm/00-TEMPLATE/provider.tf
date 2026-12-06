provider "proxmox" {
  endpoint  = var.proxmox_endpoint
  api_token = var.api_token
  insecure  = true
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