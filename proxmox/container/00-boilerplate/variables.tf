variable "target_node" {
  description = "Proxmox node"
  type        = string
  default     = "pve"
}

variable "vm_configs_dir" {
  description = "Vm Configuration directory"
  type        = string
  default     = "vm_configs"
}

variable "http_server_url" {
  description = "The http server ip"
  type        = string
  default     = "192.168.1.31:8080"
}

variable "api_token" { type = string }
variable "proxmox_endpoint" { type = string }
variable "proxmox_node" { type = string }
variable "config_files" { type = list(string) }


variable "vault_addr" {
  type    = string
  default = ""
}
variable "secret_id" {
  type    = string
  default = ""
}
variable "role_id" {
  type    = string
  default = ""
}
variable "template_vars" {
  type    = map(string)
  default = {}
}