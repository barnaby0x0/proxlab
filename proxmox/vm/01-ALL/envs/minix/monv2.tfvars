proxmox_endpoint = "https://10.10.0.18:8006/api2/json"
config_files     = ["configs/minix/monv2.yaml"]
template_vars = {
  loki_host       = "loki"
  prometheus_host = "prometheus"
  PVE_TARGET_HOST = "10.1.0.18"
}