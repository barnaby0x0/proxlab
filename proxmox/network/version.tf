terraform {
  required_providers {
    proxmox = {
      source  = "bpg/proxmox"
      version = ">= 0.100, < 0.200"
    }
  }

  backend "http" {
    lock_method   = "LOCK"
    unlock_method = "UNLOCK"
  }
}
