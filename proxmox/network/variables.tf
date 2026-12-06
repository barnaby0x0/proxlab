variable "api_token" { type = string }
variable "proxmox_endpoint" { type = string }
variable "config_files" { type = list(string) }
variable "configs_dir" {
  description = "Dossier contenant les fichiers YAML (utilisé si vm_config_files est vide)"
  type        = string
  default     = ""
}
