locals {
  ipset_k8s_lbs = "+dc/${proxmox_virtual_environment_firewall_ipset.k8s-lbs.name}"
  ipset_k8s_masters = "+dc/${proxmox_virtual_environment_firewall_ipset.k8s-masters.name}"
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

resource "proxmox_virtual_environment_cluster_firewall_security_group" "etcd-masters" {
  name    = "etcd-masters"
  comment = "Allow etcd from masters"

  rule {
    type    = "in"
    action  = "ACCEPT"
    proto   = "tcp"
    dport   = "2379"
    source  = local.ipset_k8s_masters
    comment = "Allow etcd from k8s masters"
  }
 rule {
    type    = "in"
    action  = "ACCEPT"
    proto   = "tcp"
    dport   = "2380"
    source  = local.ipset_k8s_masters
    comment = "Allow etcd from k8s masters"
  }
}

resource "proxmox_virtual_environment_cluster_firewall_security_group" "kubeletapi-masters" {
  name    = "kubeletapi-masters"
  comment = "Allow kubeletapi from masters"

  rule {
    type    = "in"
    action  = "ACCEPT"
    proto   = "tcp"
    dport   = "10250"
    source  = local.ipset_k8s_masters
    comment = "Allow kubeletapi from k8s masters"
  }
}

resource "proxmox_virtual_environment_cluster_firewall_security_group" "nodeports-dc2" {
  name    = "nodeports-dc2"
  comment = "Allow nodeports from dc2"

  rule {
    type    = "in"
    action  = "ACCEPT"
    proto   = "tcp"
    dport   = "30000:32767"
    source  = local.ipset_dc2
    comment = "Allow nodeports from dc2"
  }
}