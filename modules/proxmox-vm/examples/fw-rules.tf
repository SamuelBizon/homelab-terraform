resource "proxmox_virtual_environment_firewall_rules" "test_nginx" {
  node_name = module.test_nginx.node_name
  vm_id     = module.test_nginx.vm_id

  rule {
    security_group = "base-mgmt"
  }
  rule {
    security_group = "base-web"
  }
}