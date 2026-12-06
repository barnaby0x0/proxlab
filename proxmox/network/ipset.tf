resource "proxmox_virtual_environment_firewall_ipset" "this" {
  for_each = { for ipset in flatten([for c in local.configs : c.ipsets]) : ipset.name => ipset }
  name     = each.value.name
  comment  = try(each.value.comment, "")

  dynamic "cidr" {
    for_each = coalesce(each.value.cidrs, [])
    content {
      name    = cidr.value.name
      comment = try(cidr.value.comment, "")
      nomatch = try(cidr.value.nomatch, false)
    }
  }
}