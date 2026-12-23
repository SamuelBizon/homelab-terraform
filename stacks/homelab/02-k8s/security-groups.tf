locals {
  ipset_k8s_lbs = "+dc/${proxmox_virtual_environment_firewall_ipset.k8s-lbs.name}"
  ipset_k8s_masters = "+dc/${proxmox_virtual_environment_firewall_ipset.k8s-masters.name}"
  ipset_k8s_nodes = "+dc/${proxmox_virtual_environment_firewall_ipset.k8s-nodes.name}"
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

resource "proxmox_virtual_environment_cluster_firewall_security_group" "vrrp-k8slb" {
  name    = "vrrp-k8slb"
  comment = "Allow vrrp from k8s lb nodes"

  rule {
    type    = "in"
    action  = "ACCEPT"
    proto   = "vrrp"
    source  = local.ipset_k8s_lbs
    comment = "Allow vrrp from k8s lbs"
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

resource "proxmox_virtual_environment_cluster_firewall_security_group" "cilium-allnodes" {
  name    = "cilium-allnodes"
  comment = "Allow cilium ports from all k8s nodes"
  rule {
    type    = "in"
    action  = "ACCEPT"
    proto   = "icmp"
    source  = local.ipset_k8s_nodes
    comment = "Cilium health"
  }
  rule {
    type    = "in"
    action  = "ACCEPT"
    proto   = "tcp"
    dport   = "4240"
    source  = local.ipset_k8s_nodes
    comment = "Cilium health"
  }
  rule {
    type    = "in"
    action  = "ACCEPT"
    proto   = "tcp"
    dport   = "4244"
    source  = local.ipset_k8s_nodes
    comment = "Cilium Hubble Server"
  }
  rule {
    type    = "in"
    action  = "ACCEPT"
    proto   = "tcp"
    dport   = "4245"
    source  = local.ipset_k8s_nodes
    comment = "Cilium Hubble Relay"
  }
  rule {
    type    = "in"
    action  = "ACCEPT"
    proto   = "tcp"
    dport   = "4250"
    source  = local.ipset_k8s_nodes
    comment = "Mutual Auth"
  }
  rule {
    type    = "in"
    action  = "ACCEPT"
    proto   = "udp"
    dport   = "8472"
    source  = local.ipset_k8s_nodes
    comment = "Cilium VXLAN tunnel"
  }
  rule {
    type    = "in"
    action  = "ACCEPT"
    proto   = "tcp"
    dport   = "9962:9964"
    source  = local.ipset_k8s_nodes
    comment = "Cilium agent+operator+envoy prometheus metrics"
  }
  rule {
    type    = "in"
    action  = "ACCEPT"
    proto   = "udp"
    dport   = "51871"
    source  = local.ipset_k8s_nodes
    comment = "WireGuard encryption tunnel endpoint"
  }
}
