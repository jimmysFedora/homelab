# # proxmox backup
# resource "proxmox_vm_qemu" "pbs" {
#   bios               = "ovmf"
#   provider           = proxmox.demo
#   name               = "prx-backup-server"
#   automatic_reboot   = false
#   target_node        = "demo"
#   vmid               = 3000
#   scsihw             = "virtio-scsi-single"
#   start_at_node_boot = true
#   machine            = "q35"
#   full_clone         = false
#   tablet             = false
#   protection         = false
#   vm_state           = "running"
#   qemu_os            = "l26"
#   tags               = "storage"
#
#   cpu {
#     cores = 4
#     type  = "host"
#   }
#
#   memory = 8192
#
#   network {
#     id       = 0
#     bridge   = "vmbr0"
#     model    = "virtio"
#     firewall = true
#   }
#
#   disks {
#     scsi {
#       scsi0 {
#         disk {
#           storage    = "local-zfs"
#           size       = "8G"
#           discard    = true
#           iothread   = true
#           emulatessd = true
#         }
#       }
#     }
#     sata {
#       sata0 {
#         cdrom {
#           iso = "proxmox-nfs:iso/proxmox-backup-server_4.1-1.iso"
#         }
#       }
#     }
#   }
#
#   startup_shutdown {
#     order = 3
#   }
#
# }
#
# # docker host
# resource "proxmox_vm_qemu" "docker-prod-1" {
#   name               = "docker-prod-1"
#   provider           = proxmox.demo
#   target_node        = "demo"
#   automatic_reboot   = true
#   clone              = "debian-cloudinit"
#   full_clone         = false
#   bios               = "ovmf"
#   vmid               = 1000
#   agent              = 1
#   start_at_node_boot = true
#   scsihw             = "virtio-scsi-single"
#   tablet             = false
#   protection         = false
#   tags               = "docker"
#   vm_state           = "running"
#   ciupgrade          = false
#   # ipconfig0          = "ip=dhcp"
#   ciuser     = "docker"
#   cipassword = var.docker_prod_1_password
#   cicustom   = "vendor=local:snippets/qemu-guest-agent.yml"
#   sshkeys    = var.docker_prod_1_ssh_key
#   ipconfig0  = "ip=192.168.1.213/24,gw=192.168.1.1"
#   cpu {
#     sockets = 1
#     cores   = 6
#   }
#
#   memory = 16384
#
#   serial {
#     id   = 0
#     type = "socket"
#   }
#
#   disks {
#     scsi {
#       scsi0 {
#         disk {
#           size       = "64G"
#           storage    = "local-zfs"
#           format     = "raw"
#           discard    = true
#           emulatessd = true
#           iothread   = true
#
#         }
#       }
#     }
#     ide {
#       ide0 {
#         cloudinit {
#           storage = "local-zfs"
#         }
#       }
#     }
#   }
#
#   efidisk {
#     pre_enrolled_keys = true
#     efitype           = "4m"
#     storage           = "local-zfs"
#   }
#
#   # pci {
#   #   id          = 0
#   #   mapping_id  = "intel-igpu"
#   #   pcie        = true
#   #   primary_gpu = true
#   # }
#
#   network {
#     id       = 0
#     bridge   = "vmbr0"
#     model    = "virtio"
#     firewall = true
#   }
#
#   startup_shutdown {
#     order = 2
#   }
# }
