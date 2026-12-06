proxmox_endpoint = "https://10.10.0.18:8006/api2/json"
config_files     = ["configs/minix/test.yaml"]
template_vars = {
  # override possible du common
  # http_server_url = "192.168.1.35:8080"
  scripts = "files/scripts/install/test/script1.sh, files/scripts/install/test/script2.sh"
}
