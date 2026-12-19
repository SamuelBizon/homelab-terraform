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
    security_groups = optional(list(string), [])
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

variable "on_boot" {
  type    = bool
  default = false
}

variable "protection" {
  type    = bool
  default = false
}

variable "clone_vm_id" {
  type    = number
  default = 9010
}

variable "clone_node_name" {
  type    = string
  default = "pve1"
}

variable "clone_retries" {
  type    = number
  default = 1
}

variable "extra_disks" {
  type = list(object({
    interface    = string
    size         = number
    datastore_id = string
    iothread     = optional(bool, true)
    ssd          = optional(bool, true)
    discard      = optional(string, "on")
    file_format  = optional(string, "raw")
  }))
  default = []
}

variable "dns_servers" {
  type    = list(string)
  default = ["10.102.3.130"]
}

variable "dns_domain" {
  type    = string
  default = null
}

variable "tags" {
  type    = list(string)
  default = []
}

variable "startup" {
  type = object({
    order      = optional(number)
    up_delay   = optional(number)
    down_delay = optional(number)
  })
  default = null
}

variable "ha" {
  type = object({
    enabled        = optional(bool, true)
    state          = optional(string, "started") #started/stopped/disabled/ignored
    max_restart    = optional(number, 1)
    max_relocate   = optional(number, 1)
    failback       = optional(bool, true)
    auto_rebalance = optional(bool, false)
    comment        = optional(string, "Managed by Terraform")
  })
  default = null
}

variable "node_affinity" {
  type = object({
    nodes   = map(number) # higher number wins -> {pve1 = 2, pve2 = 1} or {pve1 = null}
    strict  = optional(bool, false)
    disable = optional(bool, false)
    comment = optional(string, "Managed by Terraform")
  })
  default = null
}
