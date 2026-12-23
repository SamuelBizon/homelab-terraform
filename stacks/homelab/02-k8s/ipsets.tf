resource "proxmox_virtual_environment_firewall_ipset" "k8s-lbs" {
  name    = "k8s-lbs"
  comment = "k8s-lbs CIDR"

  cidr {
    name    = "10.102.3.128/32"
    comment = "k8s-lb1"
  }
  cidr {
    name    = "10.102.3.129/32"
    comment = "k8s-lb2"
  }
}

resource "proxmox_virtual_environment_firewall_ipset" "k8s-masters" {
  name    = "k8s-masters"
  comment = "k8s-masters CIDR"

  cidr {
    name    = "10.102.3.121/32"
    comment = "k8s-m1"
  }
  cidr {
    name    = "10.102.3.122/32"
    comment = "k8s-m2"
  }
  cidr {
    name    = "10.102.3.123/32"
    comment = "k8s-m3"
  }
}

resource "proxmox_virtual_environment_firewall_ipset" "k8s-nodes" {
  name    = "k8s-nodes"
  comment = "k8s-nodes CIDR"

  cidr {
    name    = "10.102.3.121/32"
    comment = "k8s-m1"
  }
  cidr {
    name    = "10.102.3.122/32"
    comment = "k8s-m2"
  }
  cidr {
    name    = "10.102.3.123/32"
    comment = "k8s-m3"
  }
  cidr {
    name    = "10.102.3.124/32"
    comment = "k8s-w1"
  }
  cidr {
    name    = "10.102.3.125/32"
    comment = "k8s-w2"
  }
  cidr {
    name    = "10.102.3.126/32"
    comment = "k8s-w3"
  }
}

