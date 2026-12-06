terraform {
  required_providers {
    proxmox = {
      source = "bpg/proxmox"
    }
  }

  backend "http" {
    lock_method   = "LOCK"
    unlock_method = "UNLOCK"
  }
}
