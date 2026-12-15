module "test-nginx" {
  source = "../../../modules/proxmox-vm"

  name       = "test-nginx"
  vm_id      = 999
  tags       = ["terraform", "01-core", "test-nginx"]
  node_name  = "pve1"
  cores      = 2
  memory     = 2048
  disk_size  = 30
  on_boot    = true
  protection = false
  networks = [
    { address = "10.102.3.20/24", gateway = "10.102.3.1" },
  ]
  # dns_servers = ["1.1.1.1", "8.8.8.8"]
  # ha = {
  #   enabled      = true
  #   max_restart  = 2
  #   max_relocate = 2
  #   failback     = true
  # }
  # node_affinity = {
  #   nodes = {
  #     pve1 = 2
  #     pve2 = 1
  #     pve3 = 1
  #   }
  #   strict  = false
  #   disable = false
  # }
  # startup = {
  #   order    = 1
  #   up_delay = 3
  # }
  # extra_disks = [
  #   {
  #     interface    = "scsi1"
  #     datastore_id = "ceph-proxmox-generic"
  #     size         = 10
  #   },
  #   {
  #     interface    = "scsi2"
  #     datastore_id = "ceph-proxmox-generic"
  #     size         = 10
  #   }
  # ]
}