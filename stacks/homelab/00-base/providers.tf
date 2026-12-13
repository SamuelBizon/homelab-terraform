terraform {
  required_version = ">= 1.10"

  backend "s3" {
    bucket       = "sb-homelab-tfstate"
    key          = "homelab/base/terraform.tfstate"
    region       = "eu-north-1"
    use_lockfile = true
  }

  required_providers {
    proxmox = {
      source  = "bpg/proxmox"
      version = "~> 0.125"
    }
  }
}

provider "proxmox" {
  # Automatically reads creds from .env file
}