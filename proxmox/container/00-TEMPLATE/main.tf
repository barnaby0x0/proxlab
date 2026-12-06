data "vault_kv_secret" "secrets" {
  for_each = var.vault_secrets_paths
  path     = each.value
}

locals {
  config_files_abs = [
    for group in var.config_files : [
      for f in group : can(regex("^https?://", f)) ? f : "${path.module}/${f}"
    ]
  ]

  vault_secrets_flat = merge([
    for k, v in data.vault_kv_secret.secrets : {
      for dk, dv in v.data : "${k}_${dk}" => dv
    }
  ]...)

  template_vars = merge(
    var.template_env_vars,
    var.template_global_vars,
    var.template_vars,
    local.vault_secrets_flat,
    var.vault_addr != "" ? { VAULT_ADDR_CI = var.vault_addr } : {},
    var.role_id != "" ? { ROLE_ID_CI = var.role_id } : {},
    var.secret_id != "" ? { SECRET_ID_CI = var.secret_id } : {},
  )
}

module "fleet" {
  source        = "git::https://gitlab.com/devops-0x0/tf-module-vm-fleet.git?ref=yamlutils"
  config_files  = local.config_files_abs
  proxmox_url   = var.proxmox_endpoint
  api_token     = var.api_token
  fleet_type    = "container"
  template_vars = nonsensitive(local.template_vars)
}
