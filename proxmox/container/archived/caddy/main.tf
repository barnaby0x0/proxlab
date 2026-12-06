locals {
  config_files_abs = [for f in var.config_files : "${path.module}/${f}"]
}

module "fleet" {
  source = "git::https://gitlab.com/devops-0x0/tf-module-vm-fleet.git?ref=main"

  configs_dir     = "${path.module}/configs"
  http_server_url = var.http_server_url
  proxmox_url     = var.proxmox_endpoint
  api_token       = var.api_token
  fleet_type      = "container"
  template_vars = {
    proxmox_node  = var.proxmox_node
    VAULT_ADDR_CI = var.vault_addr
    SECRET_ID_CI  = var.secret_id
    ROLE_ID_CI    = var.role_id
  }
}