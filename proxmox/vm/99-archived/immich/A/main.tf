module "immich_a" {
  source          = "git::https://gitlab.com/devops-0x0/tf-module-vm-fleet.git?ref=1.1.0"
  vm_configs_dir  = "${path.module}/vm_configs"
  http_server_url = var.http_server_url
  proxmox_url     = var.proxmox_url
  api_token       = var.api_token
}