module "sb-dc2-technitium-dns" {
  source = "../../../modules/proxmox-vm"

  name       = "sb-dc2-technitium-dns"
  vm_id      = 101
  tags       = ["terraform", "01-core", "technitium-dns"]
  node_name  = "pve2"
  cores      = 2
  memory     = 2048
  disk_size  = 30
  on_boot    = true
  protection = true
  startup = {
    order    = 1
    up_delay = 3
  }
  dns_servers = ["1.1.1.1", "8.8.8.8"]
  networks = [
    { address = "10.102.3.20/24", gateway = "10.102.3.1" },
  ]
  ha = {
    enabled      = true
    max_restart  = 2
    max_relocate = 2
    failback     = true
  }
  node_affinity = {
    nodes = {
      pve1 = 1
      pve2 = 2
      pve3 = 1
    }
    strict  = false
    disable = false
  }
}

resource "proxmox_virtual_environment_firewall_rules" "sb-dc2-technitium-dns" {
  node_name = module.sb-dc2-technitium-dns.node_name
  vm_id     = module.sb-dc2-technitium-dns.vm_id

  rule {
    security_group = "base-mgmt"
  }
  rule {
    security_group = "base-web"
  }
}
