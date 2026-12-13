resource "proxmox_node_firewall" "pve1" {
  node_name = "pve1"
  enabled   = true
}

resource "proxmox_node_firewall" "pve2" {
  node_name = "pve2"
  enabled   = true
}

resource "proxmox_node_firewall" "pve3" {
  node_name = "pve3"
  enabled   = true
}