# docker host on prx-nv-1
resource "proxmox_vm_qemu" "docker-nv-1" {
  name               = "docker-nv-1"
  provider           = proxmox
  target_node        = "prx-nv-1"
  automatic_reboot   = true
  clone              = "debian-cloudinit"
  full_clone         = false
  bios               = "ovmf"
  vmid               = 100
  agent              = 1
  start_at_node_boot = true
  scsihw             = "virtio-scsi-single"
  tablet             = false
  protection         = false
  tags               = "docker"
  vm_state           = "stopped"
  ciupgrade          = true
  # ipconfig0          = "ip=dhcp"
  ciuser     = "docker"
  cipassword = var.docker_nv_1_password
  cicustom   = "vendor=local:snippets/qemu-guest-agent.yml"
  sshkeys    = var.docker_nv_1_ssh_key
  ipconfig0  = "ip=192.168.1.214/24,gw=192.168.1.1"
  cpu {
    sockets = 1
    cores   = 8
  }

  memory = 16384

  serial {
    id   = 0
    type = "socket"
  }

  disks {
    scsi {
      scsi0 {
        disk {
          size       = "192G"
          storage    = "local-lvm"
          format     = "raw"
          discard    = true
          emulatessd = true
          iothread   = true

        }
      }
    }
    ide {
      ide0 {
        cloudinit {
          storage = "local-lvm"
        }
      }
    }
  }

  efidisk {
    pre_enrolled_keys = true
    efitype           = "4m"
    storage           = "local-lvm"
  }

  pci {
    id          = 0
    mapping_id  = "nvidia-gpu"
    pcie        = true
    primary_gpu = true
  }

  network {
    id       = 0
    bridge   = "vmbr0"
    model    = "virtio"
    firewall = true
  }

  startup_shutdown {
    order = 2
  }
}

# gaming
resource "proxmox_vm_qemu" "gaming" {
  name               = "gaming"
  target_node        = "prx-nv-1"
  bios               = "ovmf"
  vmid               = 106
  scsihw             = "virtio-scsi-single"
  start_at_node_boot = false
  machine            = "pc-q35-10.0+pve1"
  full_clone         = false
  tablet             = false
  vm_state           = "stopped"
  qemu_os            = "win10"
  tags               = "windows"

  cpu {
    cores = 4
    type  = "x86-64-v3"
  }

  memory = 16384

  pci {
    id          = 0
    mapping_id  = "nvidia-gpu"
    pcie        = true
    primary_gpu = true
  }

  network {
    id       = 0
    bridge   = "vmbr0"
    model    = "virtio"
    firewall = true
  }

  disks {
    virtio {
      virtio0 {
        disk {
          storage  = "local-lvm"
          size     = "256G"
          discard  = true
          iothread = true
          cache    = "writeback"
        }
      }
    }
    sata {
      sata0 {
        cdrom {
          iso = "proxmox-nfs:iso/Win10_22H2_English_x64v1.iso"
        }
      }
      sata1 {
        cdrom {
          iso = "proxmox-nfs:iso/virtio-win.iso"
        }
      }
    }
  }

  efidisk {
    pre_enrolled_keys = true
    efitype           = "4m"
    storage           = "local-lvm"
  }

  tpm_state {
    storage = "local-lvm"
    version = "v2.0"
  }

  startup_shutdown {
    order            = -1
    shutdown_timeout = -1
    startup_delay    = -1
  }
}

# photo
resource "proxmox_vm_qemu" "photo" {
  name               = "photo"
  target_node        = "prx-nv-1"
  bios               = "ovmf"
  vmid               = 102
  scsihw             = "virtio-scsi-single"
  start_at_node_boot = false
  machine            = "pc-q35-10.0+pve1"
  full_clone         = false
  tablet             = false
  vm_state           = "stopped"
  qemu_os            = "win10"
  tags               = "windows"

  cpu {
    cores = 4
    type  = "x86-64-v3"
  }

  memory = 16384

  pci {
    id          = 0
    mapping_id  = "nvidia-gpu"
    pcie        = true
    primary_gpu = true
  }

  network {
    id       = 0
    bridge   = "vmbr0"
    model    = "virtio"
    firewall = true
  }

  disks {
    virtio {
      virtio0 {
        disk {
          storage  = "local-lvm"
          size     = "256G"
          discard  = true
          iothread = true
          cache    = "writeback"
        }
      }
    }
    sata {
      sata0 {
        cdrom {
          iso = "proxmox-nfs:iso/Win10_22H2_English_x64v1.iso"
        }
      }
    }
  }

  efidisk {
    pre_enrolled_keys = true
    efitype           = "4m"
    storage           = "local-lvm"
  }

  tpm_state {
    storage = "local-lvm"
    version = "v2.0"
  }

  startup_shutdown {
    order            = -1
    shutdown_timeout = -1
    startup_delay    = -1
  }
}

# school
resource "proxmox_vm_qemu" "school" {
  name               = "school"
  target_node        = "prx-nv-1"
  bios               = "ovmf"
  vmid               = 107
  scsihw             = "virtio-scsi-single"
  start_at_node_boot = false
  machine            = "pc-q35-10.0+pve1"
  full_clone         = false
  tablet             = false
  vm_state           = "stopped"
  qemu_os            = "win10"
  tags               = "windows"

  cpu {
    cores = 4
    type  = "x86-64-v3"
  }

  memory = 16384

  pci {
    id          = 0
    mapping_id  = "nvidia-gpu"
    pcie        = true
    primary_gpu = true
  }

  network {
    id       = 0
    bridge   = "vmbr0"
    model    = "virtio"
    firewall = true
  }

  disks {
    scsi {
      scsi0 {
        disk {
          storage    = "local-lvm"
          size       = "62G"
          discard    = true
          iothread   = true
          cache      = "writeback"
          emulatessd = true
        }
      }
    }
    sata {
      sata0 {
        cdrom {
          iso = "proxmox-nfs:iso/Win10_22H2_English_x64v1.iso"
        }
      }
    }
  }

  efidisk {
    pre_enrolled_keys = true
    efitype           = "4m"
    storage           = "local-lvm"
  }

  tpm_state {
    storage = "local-lvm"
    version = "v2.0"
  }

  startup_shutdown {
    order            = -1
    shutdown_timeout = -1
    startup_delay    = -1
  }
}