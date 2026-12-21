resource "proxmox_virtual_environment_firewall_ipset" "k8s-lb" {
  name    = "k8s-lb"
  comment = "k8s-lb CIDR"

  cidr {
    name    = "10.102.3.128/32"
    comment = "k8s-lb1"
  }
  cidr {
    name    = "10.102.3.129/32"
    comment = "k8s-lb2"
  }
}