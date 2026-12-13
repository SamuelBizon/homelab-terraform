module "test_nginx" {
  source = "../../../modules/proxmox-vm"

  name      = "test-nginx"
  vm_id     = 120
  node_name = "pve3"
  cores     = 2
  memory    = 2048
  disk_size = 30
  networks = [
    { address = "10.102.3.20/24", gateway = "10.102.3.1" },
  ]
}