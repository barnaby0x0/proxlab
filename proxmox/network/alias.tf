# Peut être créer au niveau des vm / container lors de leurs phases de création
#resource "proxmox_virtual_environment_firewall_alias" "this" {
#  depends_on = [proxmox_virtual_environment_vm.example]
#
#  node_name = proxmox_virtual_environment_vm.example.node_name
#  vm_id     = proxmox_virtual_environment_vm.example.vm_id
#
#  name    = "local_network"
#  cidr    = "192.168.0.0/23"
#  comment = "Managed by Terraform"
#}

resource "proxmox_virtual_environment_firewall_alias" "this" {
  for_each  = { for alias in flatten([for c in local.configs : c.aliases]) : alias.name => alias }
  name      = each.value.name
  cidr      = each.value.cidr
  comment   = each.value.comment
  node_name = try(each.value.node_name)
}
