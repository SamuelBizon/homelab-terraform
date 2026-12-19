resource "proxmox_virtual_environment_cluster_firewall_security_group" "base_ssh-mgmt" {
  name    = "base_ssh-mgmt"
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

resource "proxmox_virtual_environment_cluster_firewall_security_group" "base_http-mgmt" {
  name    = "base_http-mgmt"
  comment = "Baseline HTTP"

  rule {
    type    = "in"
    action  = "ACCEPT"
    proto   = "tcp"
    dport   = "80"
    source  = "+mgmt"
    comment = "Allow HTTP"
  }
}

resource "proxmox_virtual_environment_cluster_firewall_security_group" "base_https-mgmt" {
  name    = "base_https-mgmt"
  comment = "Baseline HTTPS"

  rule {
    type    = "in"
    action  = "ACCEPT"
    proto   = "tcp"
    dport   = "443"
    source  = "+mgmt"
    comment = "Allow HTTPS"
  }
}

resource "proxmox_virtual_environment_cluster_firewall_security_group" "base_node-exporter" {
  name    = "base_node-exporter"
  comment = "Allow Node Exporter Monitoring"

  rule {
    type    = "in"
    action  = "ACCEPT"
    proto   = "tcp"
    dport   = "9100"
    source  = "10.102.3.116"
    comment = "Allow Node Exporter Monitoring"
  }
}
