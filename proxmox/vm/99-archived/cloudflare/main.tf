locals {
  config_files_abs = [for f in var.config_files : "${path.module}/${f}"]
}

module "fleet" {
  source          = "git::https://gitlab.com/devops-0x0/tf-module-vm-fleet.git?ref=main"
  configs_dir     = "${path.module}/vm_configs"
  http_server_url = var.http_server_url
  proxmox_url     = var.proxmox_endpoint
  api_token       = var.api_token
  template_vars = {
    proxmox_node    = var.proxmox_node
    cloudfare_token = var.cloudfare_token
  }
}