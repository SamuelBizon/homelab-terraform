# homelab-terraform
Infrastructure as Code for homelab Proxmox + Ceph cluster and more

### Table of Contents
- [Proxmox Infra Overview](#proxmox-infra-overview)
- [Workflow](#workflow)
- [tfstate + state locking](#tfstate--state-locking)
- [Proxmox](#proxmox)

---

### Proxmox Infra Overview
![homelab-proxmox-infra.drawio.png](homelab-proxmox-infra.drawio.png)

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