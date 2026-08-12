packer {
  required_plugins {
    proxmox = {
      version = "1.2.3"
      source  = "github.com/hashicorp/proxmox"
    }
  }
}

variable "proxmox_api_url_demo" {
  type = string
  default = null
}

variable "proxmox_api_token_id_demo" {
  type = string
  default = null
}

variable "proxmox_api_token_demo" {
  type = string
  default = null
}

source "null" "debian_import" {
  communicator = "none"
}

build {
  sources = ["source.null.debian_import"]

  provisioner "shell-local" {
    inline = [
      <<-EOT
        ssh root@192.168.1.128 'bash -s' << 'ENDSSH'
          qm destroy 9000 || true
          qm create 9000 --name debian13-cloudinit --memory 2048 --cores 2 --net0 virtio,bridge=vmbr0
          qm importdisk 9000 /mnt/pve/proxmox-nfs/snippets/debian13-cloudinit.qcow2 local-zfs
          qm set 9000 --scsihw virtio-scsi-pci --scsi0 local-zfs:vm-9000-disk-0
          qm set 9000 --ide2 local-zfs:cloudinit
          qm set 9000 --boot c --bootdisk scsi0
          qm set 9000 --serial0 socket --vga serial0
          qm set 9000 --agent enabled=1
          qm template 9000
          echo "Template created successfully!"
ENDSSH
      EOT
    ]
  }
}