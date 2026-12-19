resource "proxmox_virtual_environment_cluster_firewall" "cluster" {
  enabled        = true
  ebtables       = true
  input_policy   = "DROP"
  output_policy  = "ACCEPT"
  forward_policy = "ACCEPT"
}

resource "proxmox_virtual_environment_firewall_rules" "cluster" {
  depends_on = [
    proxmox_virtual_environment_firewall_ipset.mgmt,
    proxmox_virtual_environment_firewall_ipset.ceph,
  ]

  rule {
    type    = "in"
    action  = "ACCEPT"
    proto   = "tcp"
    dport   = "8006"
    source  = "+mgmt"
    comment = "Proxmox Web UI & API"
  }

  rule {
    type    = "in"
    action  = "ACCEPT"
    proto   = "tcp"
    dport   = "22"
    source  = "+mgmt"
    comment = "SSH to PVE nodes"
  }

  rule {
    type    = "in"
    action  = "ACCEPT"
    proto   = "icmp"
    source  = "+mgmt"
    comment = "Allow Ping to PVE nodes"
  }

  rule {
    type    = "in"
    action  = "ACCEPT"
    source  = "+ceph"
    comment = "Allow Ceph, migration, and replication"
  }

  rule {
    type    = "in"
    action  = "ACCEPT"
    proto   = "tcp"
    dport   = "9100"
    source  = "10.102.3.116"
    comment = "Allow NodeExporter"
  }
  rule {
    type    = "in"
    action  = "ACCEPT"
    proto   = "tcp"
    dport   = "8006"
    source  = "10.102.3.116"
    comment = "Allow PVEExporter"
  }
}
