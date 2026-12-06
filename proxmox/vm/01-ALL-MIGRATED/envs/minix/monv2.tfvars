proxmox_endpoint = "https://10.10.0.18:8006/api2/json"
proxmox_node     = "minix"

template_vars = {
  loki_host       = "loki"
  prometheus_host = "prometheus"
  PVE_TARGET_HOST = "10.1.0.18"
}

# vault_secrets_paths = {
#   PVE_TOKEN = "lab/proxmox/tokens/monitoring"
#   value = "lab/proxmox/tokens/monitoring"
# }

# vault_secrets_paths = {
#   PVE_TOKEN = {
#     mount = "lab"
#     name  = "proxmox/tokens/monitoring"
#   }
# }

config_files = [
  ["http://10.10.0.31:8080/files/terraform/vms/base.yaml", "configs/minix/monv2.yaml"],
]