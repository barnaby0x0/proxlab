proxmox_endpoint = "https://10.10.0.18:8006/api2/json"

config_files = [
  ["http://10.10.0.31:8080/files/terraform/vms/base.yaml", "configs/minix/app1.yaml", "configs/minix/cmds.yaml"],
  ["http://10.10.0.31:8080/files/terraform/vms/base.yaml", "configs/minix/app2.yaml", "configs/minix/cmds.yaml"]
]