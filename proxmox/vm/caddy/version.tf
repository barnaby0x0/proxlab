terraform {
  required_providers {
    proxmox = {
      source = "bpg/proxmox"
    }
  }
  backend "http" {
    address        = "http://127.0.0.1:8080/caddy"
    lock_address   = "http://127.0.0.1:8080/caddy"
    unlock_address = "http://127.0.0.1:8080/caddy"
    lock_method    = "LOCK"
    unlock_method  = "UNLOCK"
  }
}
