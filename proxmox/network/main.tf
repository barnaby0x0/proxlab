locals {
  config_files_abs = [for f in var.config_files : "${path.module}/${f}"]
}

locals {
  default_template_vars = {
    # http_server_url = var.http_server_url
  }

  merged_template_vars = merge(local.default_template_vars)

  resolved_files = coalescelist(
    local.config_files_abs,
    var.configs_dir != "" ? [for f in fileset(var.configs_dir, "*.yaml") : "${var.configs_dir}/${f}"] : []
  )

  config_contents = [
    for file in local.resolved_files :
    base64encode(templatefile(file, local.merged_template_vars))
  ]
}


locals {
  net_configs = flatten([
    for content in local.config_contents : [
      yamldecode(
        base64decode(content)
      )
    ]
  ])
}


# locals {
#   normalized_net_configs = [
#     for config in module.config.net_configs : merge(config, {
#       subnets = [
#         for subnet in config.subnets : merge(subnet, {
#           # dhcp_range = try(subnet.dhcp_range, "toto")
#           # dhcp_range = subnet.dhcp_start == null ? null : subnet.dhcp_range
#           dhcp_range = subnet.dhcp_start == null ? null : {
#             start_address = subnet.dhcp_start
#             end_address   = subnet.dhcp_end
#           }
#         })
#       ]
#     })
#   ]
# }

module "config" {
  source      = "git::https://gitlab.com/devops-0x0/tf-module-definitions.git?ref=main"
  net_configs = local.net_configs
}

locals {
  configs = module.config.net_configs
}
