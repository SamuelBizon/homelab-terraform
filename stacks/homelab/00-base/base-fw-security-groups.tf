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

resource "proxmox_virtual_environment_cluster_firewall_security_group" "base_web" {
  name    = "base-web"
  comment = "Baseline HTTP / HTTPS"

  rule {
    type    = "in"
    action  = "ACCEPT"
    proto   = "tcp"
    dport   = "80"
    source  = "+mgmt"
    comment = "Allow HTTP"
  }

  rule {
    type    = "in"
    action  = "ACCEPT"
    proto   = "tcp"
    dport   = "443"
    source  = "+mgmt"
    comment = "Allow HTTPS"
  }
}