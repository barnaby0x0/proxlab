module "testcontainer" {
  source = "git::https://gitlab.com/devops-0x0/tf-module-vm-fleet.git?ref=main"

  configs_dir     = "${path.module}/configs"
  http_server_url = var.http_server_url
  proxmox_url     = var.proxmox_url
  api_token       = var.api_token
  fleet_type      = "container"
}