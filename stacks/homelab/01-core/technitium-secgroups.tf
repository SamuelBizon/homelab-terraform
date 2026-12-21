locals {
  ipset_dc2    = "+dc/dc2"
  ipset_vpn    = "+dc/vpn"
}

resource "proxmox_virtual_environment_cluster_firewall_security_group" "dns-dc2" {
  name    = "dns-dc2"
  comment = "DNS DC2"

  rule {
    type    = "in"
    action  = "ACCEPT"
    proto   = "tcp"
    dport   = "53"
    source  = local.ipset_dc2
    comment = "Allow DNS from dc2"
  }
  rule {
    type    = "in"
    action  = "ACCEPT"
    proto   = "udp"
    dport   = "53"
    source  = local.ipset_dc2
    comment = "Allow DNS from dc2"
  }
  rule {
    type    = "in"
    action  = "ACCEPT"
    proto   = "tcp"
    dport   = "53"
    source  = local.ipset_vpn
    comment = "Allow DNS from vpn"
  }
  rule {
    type    = "in"
    action  = "ACCEPT"
    proto   = "udp"
    dport   = "53"
    source  = local.ipset_vpn
    comment = "Allow DNS from vpn"
  }
}