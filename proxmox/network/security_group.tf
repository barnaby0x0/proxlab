resource "proxmox_virtual_environment_cluster_firewall_security_group" "this" {
  for_each = { for secgroup in flatten([for c in local.configs : c.cluster_secgroups]) : secgroup.name => secgroup }

  name    = each.value.name
  comment = each.value.comment
  dynamic "rule" {
    for_each = try(each.value.rules, null) == null ? [] : each.value.rules
    content {
      action  = rule.value.action
      comment = rule.value.comment
      dest    = rule.value.dest
      dport   = rule.value.dport
      enabled = rule.value.enabled
      iface   = rule.value.iface
      log     = rule.value.log
      macro   = rule.value.macro
      proto   = rule.value.proto
      source  = rule.value.source
      sport   = rule.value.sport
      type    = rule.value.type
    }
  }
}


# resource "proxmox_virtual_environment_node_firewall" "this" {
#   node_name           = "pve"
#   enabled             = true
#   log_level_in        = "nolog"
#   log_level_out       = "nolog"
#   log_level_forward   = "nolog"
#   ndp                 = true
#   nftables            = false
#   nosmurfs            = true
#   smurf_log_level     = "nolog"
#   tcp_flags_log_level = "nolog"
# }