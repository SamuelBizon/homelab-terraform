module "sb-dc2-k8s-lb1" {
  source = "../../../modules/proxmox-vm"

  name       = "sb-dc2-k8s-lb1"
  vm_id      = 128
  tags       = ["terraform", "02-k8s"]
  node_name  = "pve1"
  cores      = 1
  memory     = 2048
  disk_size  = 30
  on_boot    = true
  protection = true
  startup = {
    order    = 2
    up_delay = 3
  }
  networks = [
    {
      bridge          = "vlan3",
      address         = "10.102.3.128/24",
      gateway         = "10.102.3.1",
      security_groups = [
        "base_ssh-mgmt",
        "base_node-exporter",
        "kubeapi-dc2",
        "vrrp-k8slb"
        ]
    }
  ]
  ha = {
    enabled      = true
  }
  node_affinity = {
    nodes = {
      pve1 = 2
      pve3 = 1
    }
    strict  = true
    disable = false
  }
}

module "sb-dc2-k8s-lb2" {
  source = "../../../modules/proxmox-vm"

  name       = "sb-dc2-k8s-lb2"
  vm_id      = 129
  tags       = ["terraform", "02-k8s"]
  node_name  = "pve2"
  cores      = 1
  memory     = 2048
  disk_size  = 30
  on_boot    = true
  protection = true
  startup = {
    order    = 2
    up_delay = 3
  }
  networks = [
    {
      bridge          = "vlan3",
      address         = "10.102.3.129/24",
      gateway         = "10.102.3.1",
      security_groups = [
        "base_ssh-mgmt",
        "base_node-exporter",
        "kubeapi-dc2",
        "vrrp-k8slb"
        ]
    }
  ]
  ha = {
    enabled      = true
  }
  node_affinity = {
    nodes = {
      pve2 = 2
      pve3 = 1
    }
    strict  = true
    disable = false
  }
}