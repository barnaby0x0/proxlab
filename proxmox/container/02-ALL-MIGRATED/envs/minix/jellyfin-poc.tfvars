proxmox_endpoint = "https://10.10.0.18:8006/api2/json"
config_files = [
  ["http://10.10.0.31:8080/files/terraform/ct/base.yaml", "configs/minix/jellyfin-poc/commons.yaml", "configs/minix/jellyfin-poc/main.yaml"],
]
use_token = false

# vault_secrets_paths = {
#   auth_cc = "lab/certs/auth.proxlab.cc/pki"
#   # auth_internal = "lab/certs/auth.proxlab.internal/pki"
# }