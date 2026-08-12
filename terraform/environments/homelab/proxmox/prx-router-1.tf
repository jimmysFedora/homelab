# tailscale - ubuntu
resource "proxmox_lxc" "tailscale" {
  provider     = proxmox.mistyfff
  target_node  = "mistyfff"
  hostname     = "tailscale"
  password     = var.tailscale_lxc_password
  cores        = 1
  memory       = 512
  swap         = 512
  onboot       = true
  start        = true
  protection   = false
  unprivileged = true
  startup      = "order=3"

  features {
    nesting = true
  }

  rootfs {
    storage = "local-zfs"
    size    = "2G"
  }

  network {
    name   = "eth0"
    bridge = "vmbr1"
    ip     = "192.168.1.146/24"
    gw     = "192.168.1.1"
  }
}

# technitium
resource "proxmox_lxc" "technitium" {
  provider     = proxmox.mistyfff
  target_node  = "mistyfff"
  ostemplate   = "proxmox-nfs:vztmpl/debian-13-standard_13.1-2_amd64.tar.zst"
  hostname     = "technitium"
  password     = var.technitium_lxc_password
  cores        = 1
  memory       = 512
  swap         = 512
  onboot       = true
  start        = true
  protection   = false
  unprivileged = true
  startup      = "order=2"

  rootfs {
    storage = "local-zfs"
    size    = "8G"
  }

  network {
    name   = "eth0"
    bridge = "vmbr1"
    ip     = "192.168.1.199/24"
    gw     = "192.168.1.1"
  }
}

# opnsense
resource "proxmox_vm_qemu" "opnsense" {
  provider           = proxmox.mistyfff
  name               = "opnsense"
  target_node        = "mistyfff"
  bios               = "ovmf"
  vmid               = 100
  scsihw             = "virtio-scsi-single"
  start_at_node_boot = true
  machine            = "q35"
  full_clone         = false
  tablet             = false
  vm_state           = "running"
  qemu_os            = "l26"

  cpu {
    cores = 4
    type  = "host"
  }

  memory = 4096

  network {
    id       = 0
    bridge   = "vmbr0"
    model    = "virtio"
    firewall = true
    queues   = 4
  }

  network {
    id       = 1
    bridge   = "vmbr1"
    model    = "virtio"
    firewall = true
    queues   = 4
  }

  disks {
    scsi {
      scsi0 {
        disk {
          storage    = "local-zfs"
          size       = "64G"
          discard    = true
          iothread   = true
          emulatessd = true
        }
      }
    }
    # sata {
    #   sata0 {
    #     cdrom {
    #       iso = "proxmox-nfs:iso/OPNsense-25.7-dvd-amd64.iso"
    #     }
    #   }
    # }
  }

  efidisk {
    efitype           = "4m"
    storage           = "local-zfs"
    pre_enrolled_keys = true
  }

  tpm_state {
    storage = "local-zfs"
    version = "v2.0"
  }

  startup_shutdown {
    order = 1
  }
}