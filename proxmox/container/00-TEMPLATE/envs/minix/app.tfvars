proxmox_endpoint = "https://10.10.0.18:8006/api2/json"

config_files = [
  ["http://10.10.0.31:8080/files/terraform/ct/base.yaml", "configs/minix/app1.yaml", "configs/minix/cmds.yaml"],
  ["http://10.10.0.31:8080/files/terraform/ct/base.yaml", "configs/minix/app2.yaml"]
]

# Not very secure because secret can be store in the tfstate
vault_secrets_paths = {
  # cloudflare = "lab/cloudflare"
  auth_cc       = "lab/certs/auth.proxlab.cc/pki"
  auth_internal = "lab/certs/auth.proxlab.internal/pki"
}