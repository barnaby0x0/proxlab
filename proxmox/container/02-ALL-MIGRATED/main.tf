locals {
  # config_files_abs = [for f in var.config_files : "${path.module}/${f}"]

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
    local.vault_secrets_flat,
    var.template_vars,
    var.vault_addr != "" ? { VAULT_ADDR_CI = var.vault_addr } : {},
    var.role_id != "" ? { ROLE_ID_CI = var.role_id } : {},
    var.secret_id != "" ? { SECRET_ID_CI = var.secret_id } : {}
  )
}

# locals {
#   # Fusionne les YAML de chaque groupe (les URLs sont ignorées)
#   hosts_raw = [
#     for group in local.config_files_abs : merge([
#       for f in group : yamldecode(file(f)) if !can(regex("^https?://", f))
#     ]...)
#   ]

#   ssh_hosts = {
#     for h in local.hosts_raw :
#     h.hostname => split("/", h.ipv4_configs.eth0.address)[0]
#     if try(h.deploy, false) && can(h.hostname) && can(cidrhost(h.ipv4_configs.eth0.address, 0))
#   }
# }

# resource "local_file" "ssh_config" {
#   filename        = pathexpand("~/.ssh/config.d/proxlab.conf")
#   file_permission = "0600"

#   content = join("\n", [
#     for name, ip in local.ssh_hosts : <<-EOT
#     Host ${name}
#         HostName ${ip}
#         User root
#     EOT
#   ])
# }

# resource "local_file" "ssh_config" {
#   for_each = local.ssh_hosts

#   filename        = pathexpand("~/.ssh/config.d/${each.key}.conf")
#   file_permission = "0600"

#   content = <<-EOT
#     Host ${each.key}
#         HostName ${each.value}
#         User root
#   EOT
# }

module "fleet" {
  source        = "git::https://gitlab.com/devops-0x0/tf-module-vm-fleet.git?ref=yamlutils"
  config_files  = local.config_files_abs
  proxmox_url   = var.proxmox_endpoint
  api_token     = var.api_token
  fleet_type    = "container"
  template_vars = nonsensitive(local.template_vars)
}

data "vault_kv_secret" "secrets" {
  for_each = var.vault_secrets_paths
  path     = each.value
}

output "vault_secrets" {
  value = {
    for key, secret in data.vault_kv_secret.secrets :
    key => secret.data
  }
  sensitive = true
}

output "flat" {
  value     = local.vault_secrets_flat
  sensitive = true
}