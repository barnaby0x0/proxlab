terraform {
  required_providers {
    proxmox = {
      source = "bpg/proxmox"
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
