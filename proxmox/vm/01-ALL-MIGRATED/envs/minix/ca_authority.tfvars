proxmox_endpoint = "https://10.10.0.18:8006/api2/json"
proxmox_node     = "minix"
config_files = [
  ["http://10.10.0.31:8080/files/terraform/vms/base.yaml", "configs/minix/ca_authority.yaml"],
]
