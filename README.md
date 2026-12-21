# homelab-terraform
Infrastructure as Code for Homelab Infra

### Table of Contents
- [Proxmox Infra Overview](#proxmox-infra-overview)
- [Workflow](#workflow)
- [tfstate + state locking](#tfstate--state-locking)
- [Proxmox](#proxmox)
- [Creating VM Template / cloud-init](#creating-vm-template--cloud-init)

---

### Proxmox Infra Overview
![homelab-proxmox-infra.drawio.png](diagrams/homelab-proxmox-infra.drawio.png)

---

### Workflow
```bash
source .env
cd stacks/homelab/02-k8s #etc.
terraform init
terraform fmt
terraform plan
terraform apply
```

---

### tfstate + state locking
Hosted in AWS S3.
- Bucket -> `sb-homelab-tfstate`
- User -> `terraform-homelab` (Policy -> `sb-homelab-tfstate_GET-PUT-DELETE`)

---

### Proxmox
- User -> `terraform@pve!terraform`

---

### Required .env
```bash
AWS_ACCESS_KEY_ID=<>
AWS_SECRET_ACCESS_KEY=<>
PROXMOX_VE_ENDPOINT=<>
PROXMOX_VE_API_TOKEN=<>
PROXMOX_VE_INSECURE=true
```

---

### Creating VM Template / cloud-init

```bash
#download cloud-image into local storage using terraform

#inject qemu-guest-agent into cloud-image
apt install -y libguestfs-tools
virt-customize -a /var/lib/vz/template/iso/ubuntu-24.04-cloudimg-amd64.img --install qemu-guest-agent --truncate /etc/machine-id
virt-customize -a /var/lib/vz/template/iso/ubuntu-26.04-cloudimg-amd64.img --install qemu-guest-agent --truncate /etc/machine-id

#create VM
qm create 9010 --name TEMPLATE-ubuntu-24-04 \
	--ostype l26 \
	--cpu host --cores 2 \
	--memory 2048 --balloon 2048 \
	--net0 virtio,bridge=vlan3,firewall=1 \
	--scsihw virtio-scsi-single \
	--agent enabled=1 \
	--tablet 0

#import cloud-image
qm set 9010 --scsi0 ceph-proxmox-generic:0,import-from=/var/lib/vz/template/iso/ubuntu-24.04-cloudimg-amd64.img,discard=on,iothread=1

#attach virtual cloud-init drive
qm set 9010 --ide2 ceph-proxmox-generic:cloudinit

#set boot order
qm set 9010 --boot order=scsi0

#config serial console as display
qm set 9010 --serial0 socket --vga serial0

#template Vm
qm template 9010
```
