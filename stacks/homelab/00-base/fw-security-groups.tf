resource "proxmox_virtual_environment_cluster_firewall_security_group" "base_mgmt" {
  name    = "base-mgmt"
  comment = "Baseline SSH and ICMP for VMs"

  rule {
    type    = "in"
    action  = "ACCEPT"
    proto   = "tcp"
    dport   = "22"
    source  = "+mgmt"
    comment = "Allow SSH"
  }

  rule {
    type    = "in"
    action  = "ACCEPT"
    proto   = "icmp"
    source  = "+mgmt"
    comment = "Allow Ping"
  }
}
