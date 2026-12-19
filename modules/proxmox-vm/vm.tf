resource "proxmox_virtual_environment_vm" "this" {
  name       = var.name
  vm_id      = var.vm_id
  node_name  = var.node_name
  protection = var.protection
  started    = true
  on_boot    = var.on_boot
  tags       = var.tags

  clone {
    vm_id     = var.clone_vm_id
    node_name = var.clone_node_name
    retries   = var.clone_retries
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
    iothread     = true
  }

  dynamic "disk" {
    for_each = var.extra_disks

    content {
      interface    = disk.value.interface
      datastore_id = disk.value.datastore_id
      size         = disk.value.size
      file_format  = disk.value.file_format
      iothread     = disk.value.iothread
      ssd          = disk.value.ssd
      discard      = disk.value.discard
    }
  }

  dynamic "startup" {
    for_each = var.startup != null ? [1] : []
    content {
      order      = var.startup.order
      up_delay   = var.startup.up_delay
      down_delay = var.startup.down_delay
    }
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

    dynamic "dns" {
      for_each = length(var.dns_servers) > 0 || var.dns_domain != null ? [1] : []
      content {
        servers = var.dns_servers
        domain  = var.dns_domain
      }
    }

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

resource "proxmox_haresource" "this" {
  count = var.ha.enabled ? 1 : 0

  resource_id    = "vm:${proxmox_virtual_environment_vm.this.vm_id}"
  state          = var.ha.state
  max_restart    = var.ha.max_restart
  max_relocate   = var.ha.max_relocate
  failback       = var.ha.failback
  auto_rebalance = var.ha.auto_rebalance
  comment        = var.ha.comment
}

resource "proxmox_harule" "node_affinity" {
  count = var.ha.enabled && var.node_affinity != null ? 1 : 0

  rule      = "${var.name}-node-affinity"
  type      = "node-affinity"
  resources = [proxmox_haresource.this[0].resource_id]
  nodes     = var.node_affinity.nodes
  strict    = var.node_affinity.strict
  disable   = var.node_affinity.disable
  comment   = var.node_affinity.comment
}

### Sec groups ###
locals {
  firewall_rules = flatten([
    for i, net in var.networks : [
      for group in net.security_groups : {
        iface = "net${i}"
        group = group
      }
    ]
  ])
}
resource "proxmox_virtual_environment_firewall_rules" "this" {
  count     = length(local.firewall_rules) > 0 ? 1 : 0
  node_name = proxmox_virtual_environment_vm.this.node_name
  vm_id     = proxmox_virtual_environment_vm.this.vm_id

  dynamic "rule" {
    for_each = local.firewall_rules
    content {
      security_group = rule.value.group
      iface          = rule.value.iface
    }
  }
}
### Sec groups ###