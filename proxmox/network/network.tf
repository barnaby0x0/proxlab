resource "proxmox_sdn_applier" "vnet_applier" {
  depends_on = [
    proxmox_sdn_zone_simple.this,
    proxmox_sdn_vnet.this,
    proxmox_sdn_subnet.this,
  ]
}

resource "proxmox_sdn_applier" "finalizer" {
}

resource "proxmox_sdn_zone_simple" "this" {
  # for_each = { for zone in local.configs.zones : zone.id => zone }
  for_each = { for zone in flatten([for c in local.configs : c.zones]) : zone.id => zone }
  id       = each.value.id
  dhcp     = each.value.dhcp
  ipam     = each.value.ipam
  mtu      = each.value.mtu
  nodes    = each.value.nodes
  depends_on = [
    proxmox_sdn_applier.finalizer
  ]
}

resource "proxmox_sdn_vnet" "this" {
  for_each = { for vnet in flatten([for c in local.configs : c.vnets]) : vnet.id => vnet }
  id       = each.value.id
  zone     = each.value.zone

  depends_on = [
    proxmox_sdn_applier.finalizer,
    proxmox_sdn_zone_simple.this
  ]
}

resource "proxmox_sdn_subnet" "this" {
  for_each = { for subnet in flatten([for c in local.configs : c.subnets]) : subnet.cidr => subnet }
  cidr     = each.value.cidr
  vnet     = each.value.vnet
  gateway  = each.value.gateway
  snat     = try(each.value.snat, false)

  # BUG: Terraform en attente de résolution !!
  dhcp_range = {
    start_address = each.value.dhcp_range.start_address
    end_address   = each.value.dhcp_range.end_address
  }

  depends_on = [
    proxmox_sdn_applier.finalizer,
    proxmox_sdn_vnet.this
  ]
}
