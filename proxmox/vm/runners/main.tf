# locals {
#   vm_configs = flatten([
#     for file in fileset(var.vm_configs_dir, "*.yaml") : [
#       base64encode(templatefile("${var.vm_configs_dir}/${file}", {
#         http_server_url = var.http_server_url
#         gitlab_nixos_token  = var.gitlab_runner_token_nixos
#         gitlab_ubuntu_token = var.gitlab_runner_token_ubuntu
#       }))
#     ]
#   ])
# }

# module "vms" {
#   source = "git::https://gitlab.com/devops-0x0/terraform-modules.git//modules/vms?ref=1.0.0"
#   proxmox_url    = var.proxmox_url
#   api_token      = var.api_token
#   vm_definitions = local.vm_configs
# }

locals {
  config_files_abs = [for f in var.config_files : "${path.module}/${f}"]
}

module "runners" {
  source          = "git::https://gitlab.com/devops-0x0/tf-module-vm-fleet.git?ref=main"
  config_files    = local.config_files_abs
  http_server_url = var.http_server_url
  proxmox_url     = var.proxmox_endpoint
  api_token       = var.api_token
  template_vars = {
    gitlab_nixos_token  = var.gitlab_runner_token_nixos
    gitlab_ubuntu_token = var.gitlab_runner_token_ubuntu
    deploy              = var.deploy
    started             = var.started
    proxmox_node        = var.proxmox_node
  }

  fleet_type = "vm"
}