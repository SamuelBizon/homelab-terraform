module "sb-dc2-technitium-dns" {
  source = "../../../modules/proxmox-vm"

  name       = "sb-dc2-technitium-dns"
  vm_id      = 101
  tags       = ["terraform", "01-core"]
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
  dns_servers = ["9.9.9.9"]
  networks = [
    {
      bridge          = "vlan3",
      address         = "10.102.3.130/24",
      gateway         = "10.102.3.1",
      security_groups = ["base_ssh-mgmt", "base_http-mgmt", "base_https-mgmt", "dns-dc2", "base_node-exporter"]
    }
  ]
  ha = {
    enabled      = true
    max_restart  = 2
    max_relocate = 2
    failback     = false
  }
}
