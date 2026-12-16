resource "proxmox_virtual_environment_firewall_ipset" "mgmt" {
  name    = "mgmt"
  comment = "vlan2, vlan10, mypc-net"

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