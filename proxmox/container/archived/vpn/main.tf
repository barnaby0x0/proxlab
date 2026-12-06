locals {
  config_files_abs = [for f in var.config_files : "${path.module}/${f}"]
}

module "fleet" {
  source = "git::https://gitlab.com/devops-0x0/tf-module-vm-fleet.git?ref=main"

  # configs_dir     = "${path.module}/configs"
  config_files    = local.config_files_abs
  http_server_url = var.http_server_url
  proxmox_url     = var.proxmox_endpoint
  api_token       = var.api_token
  fleet_type      = "container"
  template_vars = {
    proxmox_node       = var.proxmox_node
    vpn_privatekey     = var.vpn_private_key
    vpn_publickey      = var.vpn_public_key
    vps_wg_public_ip   = var.vps_wg_public_ip
    vps_wg_public_port = var.vps_wg_public_port

  }
}
