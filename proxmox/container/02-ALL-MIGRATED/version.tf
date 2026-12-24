terraform {
  required_providers {
    proxmox = {
      source = "bpg/proxmox"
      # version = "0.113.0"
      version = ">= 0.113.0"
    }
  }

  backend "http" {
    lock_method   = "LOCK"
    unlock_method = "UNLOCK"
  }
}