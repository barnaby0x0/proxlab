proxmox_endpoint = "https://10.10.0.18:8006/api2/json"
proxmox_node     = "minix"
config_files = [
  ["http://10.10.0.31:8080/files/terraform/vms/base.yaml", "configs/minix/immich/immich.yaml", "configs/minix/immich/immichA.yaml"],
  ["http://10.10.0.31:8080/files/terraform/vms/base.yaml", "configs/minix/immich/immich.yaml", "configs/minix/immich/immichB.yaml"],
]