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
variable "ovverrides" {
  type    = list(map(string))
  default = []
}

variable "vault_secrets_paths" {
  type    = map(string)
  default = {}
}

# variable "vault_secrets_paths" {
#   type = map(object({
#     mount = string
#     name  = string
#   }))
#   default = {}
# }