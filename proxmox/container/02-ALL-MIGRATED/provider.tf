provider "proxmox" {
  endpoint = var.proxmox_endpoint
  # api_token = var.api_token

  # username = var.proxmox_username
  # password = var.proxmox_password

  # Si use_token est vrai, on utilise api_token, sinon on le met à null
  api_token = var.use_token ? var.api_token : null

  # Si use_token est faux, on utilise username/password, sinon null
  username = var.use_token ? null : var.proxmox_username
  password = var.use_token ? null : var.proxmox_password

  insecure = true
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
