locals {
  ipset_k8s_lb = "+dc/${proxmox_virtual_environment_firewall_ipset.k8s-lb.name}"
  ipset_dc2    = "+dc/dc2"
  ipset_vpn    = "+dc/vpn"
}

resource "proxmox_virtual_environment_cluster_firewall_security_group" "kubeapi-dc2" {
  name    = "kubeapi-dc2"
  comment = "Allow kubeapi from DC2 + VPN"

  rule {
    type    = "in"
    action  = "ACCEPT"
    proto   = "tcp"
    dport   = "6443"
    source  = local.ipset_dc2
    comment = "Allow kubeapi from dc2"
  }
  rule {
    type    = "in"
    action  = "ACCEPT"
    proto   = "tcp"
    dport   = "6443"
    source  = local.ipset_vpn
    comment = "Allow kubeapi from vpn"
  }
}

resource "proxmox_virtual_environment_cluster_firewall_security_group" "kubeapi-lb" {
  name    = "kubeapi-lb"
  comment = "Allow kubeapi from LBs"

  rule {
    type    = "in"
    action  = "ACCEPT"
    proto   = "tcp"
    dport   = "6443"
    source  = local.ipset_k8s_lb
    comment = "Allow kubeapi from k8s LBs"
  }
}