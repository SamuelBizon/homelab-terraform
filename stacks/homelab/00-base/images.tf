locals {
  proxmox_nodes = toset(["pve1", "pve2", "pve3"])
}

resource "proxmox_download_file" "ubuntu_24_04_cloudimg" {
  for_each = local.proxmox_nodes

  content_type       = "iso"
  datastore_id       = "local"
  node_name          = each.value
  file_name          = "ubuntu-24.04-cloudimg-amd64.img"
  url                = "https://cloud-images.ubuntu.com/noble/20261017/noble-server-cloudimg-amd64.img"
  checksum           = "04e8f2461a16a44e78a370284471f29616cdd9baf1893df25807b71f985b6c94"
  checksum_algorithm = "sha256"
  overwrite          = false
}

resource "proxmox_download_file" "ubuntu_24_04_iso" {
  for_each = local.proxmox_nodes

  content_type       = "iso"
  datastore_id       = "local"
  node_name          = each.value
  file_name          = "ubuntu-24.04.5-live-server-amd64.iso"
  url                = "https://releases.ubuntu.com/24.04/ubuntu-24.04.5-live-server-amd64.iso"
  checksum           = "97f3d7ffb032c3eb3b23d2c8be9cc76e60c2c1f2c0146ba5ba9fe01cafae0fd8"
  checksum_algorithm = "sha256"
  overwrite          = false
}

resource "proxmox_download_file" "ubuntu_26_04_cloudimg" {
  for_each = local.proxmox_nodes

  content_type       = "iso"
  datastore_id       = "local"
  node_name          = each.value
  file_name          = "ubuntu-26.04-cloudimg-amd64.img"
  url                = "https://cloud-images.ubuntu.com/resolute/20261129/resolute-server-cloudimg-amd64.img"
  checksum           = "28e6cfe70a195c262710462f8047639f7948b48adcb4a3f1417fe1a53850ab6d"
  checksum_algorithm = "sha256"
  overwrite          = false
}

resource "proxmox_download_file" "ubuntu_26_04_iso" {
  for_each = local.proxmox_nodes

  content_type       = "iso"
  datastore_id       = "local"
  node_name          = each.value
  file_name          = "ubuntu-26.04.1-live-server-amd64.iso"
  url                = "https://releases.ubuntu.com/26.04/ubuntu-26.04.1-live-server-amd64.iso"
  checksum           = "cc8a95cde20f6ced61a322420de00f10cc3c90ced545daa46cb9c1a117f1d927"
  checksum_algorithm = "sha256"
  overwrite          = false
}