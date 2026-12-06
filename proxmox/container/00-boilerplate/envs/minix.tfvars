proxmox_endpoint = "https://10.10.0.18:8006/api2/json"
proxmox_node     = "minix"
config_files     = ["vm_configs/minix.yaml"]
template_vars = {
  proxmox_node = "minix"
}