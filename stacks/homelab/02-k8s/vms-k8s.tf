module "sb-dc2-k8s-m1" {
  source = "../../../modules/proxmox-vm"

  name       = "sb-dc2-k8s-m1"
  vm_id      = 121
  tags       = ["terraform", "02-k8s"]
  node_name  = "pve1"
  cores      = 2
  memory     = 4096
  disk_size  = 40
  on_boot    = true
  protection = true
  startup = {
    order    = 2
    up_delay = 3
  }
  networks = [
    {
      bridge          = "vlan3",
      address         = "10.102.3.121/24",
      gateway         = "10.102.3.1",
      security_groups = [
        "base_ssh-mgmt",
        "base_node-exporter",
        "kubeapi-dc2",
        "etcd-masters",
        "kubeletapi-masters",
        "nodeports-dc2",
        "cilium-allnodes"
        ]
    }
  ]
  ha = {
    enabled = false
  }
  node_affinity = {
    nodes = {
      pve1 = 2
    }
    strict  = true
    disable = false
  }
}

module "sb-dc2-k8s-m2" {
  source = "../../../modules/proxmox-vm"

  name       = "sb-dc2-k8s-m2"
  vm_id      = 122
  tags       = ["terraform", "02-k8s"]
  node_name  = "pve2"
  cores      = 2
  memory     = 4096
  disk_size  = 40
  on_boot    = true
  protection = true
  startup = {
    order    = 2
    up_delay = 3
  }
  networks = [
    {
      bridge          = "vlan3",
      address         = "10.102.3.122/24",
      gateway         = "10.102.3.1",
      security_groups = [
        "base_ssh-mgmt",
        "base_node-exporter",
        "kubeapi-dc2",
        "etcd-masters",
        "kubeletapi-masters",
        "nodeports-dc2",
        "cilium-allnodes"
        ]
    }
  ]
  ha = {
    enabled = false
  }
  node_affinity = {
    nodes = {
      pve2 = 2
    }
    strict  = true
    disable = false
  }
}

module "sb-dc2-k8s-m3" {
  source = "../../../modules/proxmox-vm"

  name       = "sb-dc2-k8s-m3"
  vm_id      = 123
  tags       = ["terraform", "02-k8s"]
  node_name  = "pve3"
  cores      = 2
  memory     = 4096
  disk_size  = 40
  on_boot    = true
  protection = true
  startup = {
    order    = 2
    up_delay = 3
  }
  networks = [
    {
      bridge          = "vlan3",
      address         = "10.102.3.123/24",
      gateway         = "10.102.3.1",
      security_groups = [
        "base_ssh-mgmt",
        "base_node-exporter",
        "kubeapi-dc2",
        "etcd-masters",
        "kubeletapi-masters",
        "nodeports-dc2",
        "cilium-allnodes"
        ]
    }
  ]
  ha = {
    enabled = false
  }
  node_affinity = {
    nodes = {
      pve3 = 2
    }
    strict  = true
    disable = false
  }
}

module "sb-dc2-k8s-w1" {
  source = "../../../modules/proxmox-vm"

  name       = "sb-dc2-k8s-w1"
  vm_id      = 124
  tags       = ["terraform", "02-k8s"]
  node_name  = "pve1"
  cores      = 4
  memory     = 8192
  disk_size  = 60
  on_boot    = true
  protection = true
  startup = {
    order    = 2
    up_delay = 3
  }
  networks = [
    {
      bridge          = "vlan3",
      address         = "10.102.3.124/24",
      gateway         = "10.102.3.1",
      security_groups = [
        "base_ssh-mgmt",
        "base_node-exporter",
        "kubeletapi-masters",
        "nodeports-dc2",
        "cilium-allnodes"
        ]
    }
  ]
  ha = {
    enabled = false
  }
  node_affinity = {
    nodes = {
      pve1 = 2
    }
    strict  = true
    disable = false
  }
}

module "sb-dc2-k8s-w2" {
  source = "../../../modules/proxmox-vm"

  name       = "sb-dc2-k8s-w2"
  vm_id      = 125
  tags       = ["terraform", "02-k8s"]
  node_name  = "pve2"
  cores      = 4
  memory     = 8192
  disk_size  = 60
  on_boot    = true
  protection = true
  startup = {
    order    = 2
    up_delay = 3
  }
  networks = [
    {
      bridge          = "vlan3",
      address         = "10.102.3.125/24",
      gateway         = "10.102.3.1",
      security_groups = [
        "base_ssh-mgmt",
        "base_node-exporter",
        "kubeletapi-masters",
        "nodeports-dc2",
        "cilium-allnodes"
        ]
    }
  ]
  ha = {
    enabled = false
  }
  node_affinity = {
    nodes = {
      pve2 = 2
    }
    strict  = true
    disable = false
  }
}

module "sb-dc2-k8s-w3" {
  source = "../../../modules/proxmox-vm"

  name       = "sb-dc2-k8s-w3"
  vm_id      = 126
  tags       = ["terraform", "02-k8s"]
  node_name  = "pve3"
  cores      = 4
  memory     = 8192
  disk_size  = 60
  on_boot    = true
  protection = true
  startup = {
    order    = 2
    up_delay = 3
  }
  networks = [
    {
      bridge          = "vlan3",
      address         = "10.102.3.126/24",
      gateway         = "10.102.3.1",
      security_groups = [
        "base_ssh-mgmt",
        "base_node-exporter",
        "kubeletapi-masters",
        "nodeports-dc2",
        "cilium-allnodes"
        ]
    }
  ]
  ha = {
    enabled = false
  }
  node_affinity = {
    nodes = {
      pve3 = 2
    }
    strict  = true
    disable = false
  }
}
