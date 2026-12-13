resource "proxmox_virtual_environment_vm" "this" {
  name       = var.name
  vm_id      = var.vm_id
  node_name  = var.node_name
  protection = false
  started    = true
  on_boot    = true

  clone {
    vm_id     = 9010
    node_name = "pve1"
  }

  agent {
    enabled = true
    timeout = "3m"
  }

  cpu {
    cores = var.cores
    type  = var.cpu_type
  }

  memory {
    dedicated = var.memory
  }

  disk {
    datastore_id = "ceph-proxmox-generic"
    interface    = "scsi0"
    size         = var.disk_size
    discard      = "on"
    ssd          = true
  }

  dynamic "network_device" {
    for_each = var.networks
    content {
      bridge   = network_device.value.bridge
      vlan_id  = network_device.value.vlan_id
      firewall = network_device.value.firewall
    }
  }

  initialization {
    datastore_id = "ceph-proxmox-generic"

    dynamic "ip_config" {
      for_each = var.networks
      content {
        ipv4 {
          address = ip_config.value.address
          gateway = ip_config.value.gateway
        }
      }
    }

    user_account {
      username = var.username
      keys     = var.ssh_keys
    }
  }

  lifecycle {
    ignore_changes = [node_name]
  }
}

resource "proxmox_virtual_environment_firewall_options" "this" {
  node_name = proxmox_virtual_environment_vm.this.node_name
  vm_id     = proxmox_virtual_environment_vm.this.vm_id
  enabled   = true
}
