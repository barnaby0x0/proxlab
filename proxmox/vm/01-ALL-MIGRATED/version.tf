terraform {
  required_providers {
    proxmox = {
      source  = "bpg/proxmox"
      version = ">= 0.113.0"
    }
    yamlutils = {
      source = "victor/yamlutils"
      # pas de version pinnée : on passe par dev_overrides en local
    }
  }

  backend "http" {
    lock_method   = "LOCK"
    unlock_method = "UNLOCK"
  }
}
