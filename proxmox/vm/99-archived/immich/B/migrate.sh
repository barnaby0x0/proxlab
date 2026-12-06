# 1. Fichier cloud-init meta
terraform state mv \
  'module.immich_b.module.vms.proxmox_virtual_environment_file.cloud_meta_config["immichB"]' \
  'module.immich_b.module.vms[0].proxmox_virtual_environment_file.cloud_meta_config["immichB"]'

# 2. Fichier cloud-init network
terraform state mv \
  'module.immich_b.module.vms.proxmox_virtual_environment_file.cloud_network_config["immichB"]' \
  'module.immich_b.module.vms[0].proxmox_virtual_environment_file.cloud_network_config["immichB"]'

# 3. Fichier cloud-init user
terraform state mv \
  'module.immich_b.module.vms.proxmox_virtual_environment_file.cloud_user_config["immichB"]' \
  'module.immich_b.module.vms[0].proxmox_virtual_environment_file.cloud_user_config["immichB"]'

# 4. La VM elle-même
terraform state mv \
  'module.immich_b.module.vms.proxmox_virtual_environment_vm.vm["immichB"]' \
  'module.immich_b.module.vms[0].proxmox_virtual_environment_vm.vm["immichB"]'
