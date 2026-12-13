variable "name" {
  type = string
}
variable "vm_id" {
  type = number
}
variable "node_name" {
  type = string
}
variable "cores" {
  type    = number
  default = 2
}
variable "cpu_type" {
  type    = string
  default = "host"
}
variable "memory" {
  type    = number
  default = 2048
}
variable "disk_size" {
  type    = number
  default = 20
}
variable "networks" {
  type = list(object({
    bridge   = optional(string, "vlan3")
    vlan_id  = optional(number, null)
    firewall = optional(bool, true)
    address  = optional(string, "dhcp")
    gateway  = optional(string, null)
  }))
  default = [{}]
}
variable "username" {
  type    = string
  default = "ansible"
}
variable "ssh_keys" {
  type = list(string)
  default = [
    "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIH/uehNebdPxu6lIPcdjyzAxEizhxUKuCeeq24lcCrd1 ansible@homelab",
    "ssh-rsa AAAAB3NzaC1yc2EAAAADAQABAAABgQDXUanQtAxzm942Y/xU3PqAgnO2zyy8IO1TRfuq61QSA0UnZZZNLbnmEl6v+DNVaa3BDl4FKKw2x3wHbYgHeG5q+kt8rovwnNeDzLMwNDSskBYw4g12C9vD8nVum6IMi4h39OEUNScJQRLTgHM2+C2j8FVco1oo6bypcrkaaIlRdHXYLpUb72nqvopm9WBVBE/Xna8WMuQ8bN4JOf/EiKMdqf63kiQLkUqiWAi0eCL9ugEIeIqEp/lboX3Y7aVgoAMtbv9rJfO1LmUT9V7gWXWRtd6hBERzaHvUzQhuPbJo/ZaroACDGTMD1Lvj2u+CA+cTwmXABuZE502I+Xtkwek1TTMsyH/OogOd91bj9QOnWGqXDqQ5WOJT69SEOeohtO+FxWY8+BvoRadB+EfK7BSBC5ZWLvLTDgJyfF0rROGfUBOBtd+MTHK7awlPgOsJX+o9rdSt4ZMDaFgUqyZX6RcDoLeR6w2LbSSSl6bq+raqvLIPOZI8G/9aIwANN6MkKyE= samue@Sam-Lenovo",
  ]
}