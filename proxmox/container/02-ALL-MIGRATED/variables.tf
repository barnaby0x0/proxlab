variable "api_token" { type = string }
variable "proxmox_endpoint" { type = string }
variable "config_files" { type = list(list(string)) }

variable "vault_addr" {
  type    = string
  default = ""
}
variable "vault_login_path" {
  type    = string
  default = "auth/approle/login"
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
variable "template_env_vars" {
  type    = map(string)
  default = {}
}
variable "template_global_vars" {
  type    = map(string)
  default = {}
}

variable "proxmox_password" {
  type    = string
  default = null
}

variable "proxmox_username" {
  type    = string
  default = null
}

variable "use_token" {
  type    = bool
  default = true
}

variable "vault_secrets_paths" {
  type    = map(string)
  default = {}
}