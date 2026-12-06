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
  address          = var.vault_addr
  skip_child_token = true
  auth_login {
    path = var.vault_login_path
    parameters = {
      role_id   = var.role_id
      secret_id = var.secret_id
    }
  }
}
