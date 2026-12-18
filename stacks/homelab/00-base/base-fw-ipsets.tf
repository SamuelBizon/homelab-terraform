resource "proxmox_virtual_environment_firewall_ipset" "mgmt" {
  name    = "mgmt"
  comment = "vlan2, vlan10, mypc-net, vpn"

  cidr {
    name    = "10.102.2.0/24"
    comment = "vlan2"
  }
  cidr {
    name    = "10.102.10.0/24"
    comment = "vlan10"
  }
  cidr {
    name    = "10.102.0.0/24"
    comment = "mypc-net"
  }
  cidr {
    name    = "10.234.234.0/24"
    comment = "vpn cidr"
  }
}
resource "proxmox_virtual_environment_firewall_ipset" "ceph" {
  name    = "ceph"
  comment = "Ceph & migration network"

  cidr {
    name    = "10.102.4.0/24"
    comment = "Ceph & migration network"
  }
}
resource "proxmox_virtual_environment_firewall_ipset" "dc2" {
  name    = "dc2"
  comment = "DC2 networks"

  cidr {
    name    = "10.102.0.0/16"
    comment = "DC2 Networks"
  }
}
resource "proxmox_virtual_environment_firewall_ipset" "vpn" {
  name    = "vpn"
  comment = "VPN CIDR"

  cidr {
    name    = "10.234.234.0/24"
    comment = "VPN CIDR"
  }
}