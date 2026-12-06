locals {
  config_files_abs = [for f in var.config_files : "${path.module}/${f}"]

  template_vars = merge(
    var.template_env_vars,
    var.template_global_vars,
    var.template_vars,
    var.vault_addr != "" ? { VAULT_ADDR_CI = var.vault_addr } : {},
    var.role_id != "" ? { ROLE_ID_CI = var.role_id } : {},
    var.secret_id != "" ? { SECRET_ID_CI = var.secret_id } : {}
  )
}


module "fleet" {
  source       = "git::https://gitlab.com/devops-0x0/tf-module-vm-fleet.git?ref=main"
  config_files = local.config_files_abs
  # http_server_url = var.http_server_url
  proxmox_url   = var.proxmox_endpoint
  api_token     = var.api_token
  fleet_type    = "container"
  template_vars = local.template_vars
}


# output "ct_configs" {
#   value = module.fleet.ct_configs
# }