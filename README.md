# Welcome to my Home(lab) 🏡

<https://www.mistyfumes.dev/>

## Introduction

Here you will find all the documentation of my homelab.

This repository is where I do all my testing, tinkering, and all-in-all a space for me to play, and work! It does have a serious note as well, since I will be working with my own personal data and require me to think about the whole process of deployment and maintenance!

## 🖥️ Hardware
Proxmox VE is used as a Type 1 hypervisor for some of my compute nodes to make better use of resources and provides a testing ground for experimenting with new software/configurations.
| System                   | Role           | CPU   | RAM   | Graphics | Disk (boot) | Disk (storage) |
|--------------------------|----------------|-------|-------|----------|-------------|----------------|
| Lenovo M720Q Tiny | Proxmox VE + OPNsense Firewall | Intel i5-9400T | 16GB DDR4 | Intel UHD 630 | - | 256GB NVMe
| Lenovo M720Q Tiny | k3s (Debian) | Intel i5-8400T | 64GB DDR4 | Intel UHD 630 | - | 1TB NVMe
| Lenovo M720Q Tiny | Unused | Intel i5-8500T | 64GB DDR4 | Intel UHD 630 | - | 960GB PM863a SSD
| Aoostar WTR Pro | TrueNAS | Intel N150 | 32GB DDR4 | Intel Graphics | 1TB SSD | 2x 1TB NVMe (cache) & 3x 8TB HDD (3-way mirror)
| Custom Server | Proxmox VE (GPU VMs) | AMD Ryzen 7 3700X | 32GB DDR4 |  RTX 3080 | - | 960GB SM863a SSD

---
### Infrastructure & Operations
| Icon | Name | Description |
|------|------|-------------|
| <img src="https://cdn.jsdelivr.net/gh/homarr-labs/dashboard-icons/png/flux-cd.png" width="30" alt="FluxCD logo"> | [FluxCD](https://fluxcd.io/) | A GitOps tool for automating Kubernetes deployments from Git repositories. |
| <img src="https://github.com/controlplaneio-fluxcd.png" width="30" alt="Flux Operator logo"> | [Flux Operator](https://fluxoperator.dev/) | A Kubernetes CRD controller that manages the lifecycle of CNCF Flux. It automates installation, configuration, and upgrades of Flux controllers through a declarative API. |
| <img src="https://github.com/getsops.png" width="30" alt="SOPS logo"> | [SOPS](https://getsops.io/) | An editor for encrypted files. Used with age for the one secret kept in Git: the Bitwarden token External Secrets logs in with. Flux decrypts it in the cluster. |
| <img src="https://github.com/external-secrets.png" width="30" alt="External Secrets logo"> | [External Secrets](https://external-secrets.io/) | A Kubernetes operator that syncs secrets from external secret managers into Kubernetes Secrets, backed here by Bitwarden Secrets Manager. |
| <img src="https://github.com/bitwarden.png" width="30" alt="Bitwarden logo"> | [Bitwarden Secrets Manager](https://bitwarden.com/products/secrets-manager/) | A secrets manager for machine credentials, used as the External Secrets backend via the in-cluster Bitwarden SDK server. |
| <img src="https://github.com/stakater.png" width="30" alt="Reloader logo"> | [Reloader](https://github.com/stakater/Reloader) | A Kubernetes controller that performs rolling restarts when the ConfigMaps or Secrets a workload depends on change. |
| <img src="https://avatars.githubusercontent.com/u/73407405?s=48&v=4" width="30" alt="democratic-csi logo"> | [democratic-csi](https://github.com/democratic-csi/democratic-csi) | A CSI driver for Kubernetes that provides dynamic provisioning of persistent volumes backed by TrueNAS via iSCSI. |
| <img src="https://avatars.githubusercontent.com/u/17888862?s=48&v=4$0" width="30" alt="Intel Device Plugins logo"> | [Intel Device Plug-ins](https://github.com/intel/intel-device-plugins-for-kubernetes) | A framework for enabling Intel hardware resources (like QuickSync GPUs) within Kubernetes clusters for transcoding and AI. |
| <img src="https://github.com/kubevirt.png" width="30" alt="KubeVirt logo"> | [KubeVirt](https://kubevirt.io/) | A Kubernetes add-on for running virtual machines alongside containers, paired with CDI for importing VM disk images. |
| <img src="https://cdn.jsdelivr.net/gh/homarr-labs/dashboard-icons/png/kyverno.png" width="30" alt="Kyverno logo"> | [Kyverno](https://kyverno.io/) | A policy engine for Kubernetes. CEL policies in `infrastructure/configs/base/policies` run in Gitea Actions against the fully rendered cluster on every pull request (for example, every image must pin a digest). |
| <img src="https://cdn.jsdelivr.net/gh/homarr-labs/dashboard-icons/png/traefik.png" width="30" alt="Traefik logo"> | [Traefik](https://traefik.io/) | An open-source Edge Router that makes publishing your services a fun and easy experience. Apps are moving from Ingress to the Gateway API. |
| <img src="https://avatars.githubusercontent.com/ml/287?s=82&v=4" width="30" alt="Renovate logo"> | [Renovate](https://www.mend.io/renovate/) | An automated dependency update tool that creates and maintains pull requests for your dependencies. |
| <img src="https://cdn.jsdelivr.net/gh/homarr-labs/dashboard-icons/png/authentik.png" width="30" alt="Authentik logo"> | [Authentik](https://goauthentik.io/) | An open-source identity and access management platform providing authentication, authorization, and single sign-on (SSO) capabilities. Providers and applications are declared as blueprints in `apps/production/authentik/blueprints`, with an LDAP outpost for apps like Jellyfin and forward auth for apps without SSO. |
| <img src="https://avatars.githubusercontent.com/u/100373852?s=200&v=4" width="30" alt="CloudNativePG logo"> | [CloudNativePG](https://cloudnative-pg.io/) | A Kubernetes operator for deploying and managing PostgreSQL clusters. Every app database runs on it, and the Barman Cloud plugin archives WAL and base backups to Garage. |
| <img src="https://cdn.jsdelivr.net/gh/homarr-labs/dashboard-icons/png/mariadb.png" width="30" alt="MariaDB logo"> | [MariaDB Operator](https://github.com/mariadb-operator/mariadb-operator) | A Kubernetes operator for running MariaDB, used by the apps that need MySQL (Seafile and Snipe-IT). |
| <img src="https://cdn.jsdelivr.net/gh/homarr-labs/dashboard-icons/png/velero.png" width="30" alt="Velero logo"> | [Velero](https://velero.io/) | A backup tool for Kubernetes resources and volumes, writing to Garage. Installed; backup schedules are still being set up. |
| <img src="https://cdn.jsdelivr.net/gh/homarr-labs/dashboard-icons/png/grafana.png" width="30" alt="Grafana logo"> | [kube-prometheus-stack](https://github.com/prometheus-community/helm-charts/tree/main/charts/kube-prometheus-stack) | Prometheus, Grafana and Alertmanager for cluster metrics and dashboards. |
| <img src="https://cdn.jsdelivr.net/gh/homarr-labs/dashboard-icons/png/cert-manager.png" width="30" alt="cert-manager logo"> | [cert-manager](https://cert-manager.io/) | A Kubernetes-native certificate controller that automates the management and issuance of TLS certificates from various issuing sources. |


### Platform & Networking
| Icon | Name | Description |
|------|------|-------------|
| <img src="https://cdn.jsdelivr.net/gh/homarr-labs/dashboard-icons/png/truenas.png" width="30" alt="TrueNAS logo"> | [TrueNAS](https://www.truenas.com/) | An open-source storage operating system built on ZFS, providing network-attached storage with enterprise-grade data protection. |
| <img src="https://cdn.jsdelivr.net/gh/homarr-labs/dashboard-icons/png/garage.png" width="30" alt="Garage logo"> | [Garage](https://garagehq.deuxfleurs.fr/) | A lightweight S3-compatible object store, running as a TrueNAS app outside the cluster as the backup target for databases and the encrypted OpenTofu state. |
| <img src="https://cdn.jsdelivr.net/gh/homarr-labs/dashboard-icons/png/proxmox.png" width="30" alt="Proxmox VE logo"> | [Proxmox VE](https://www.proxmox.com/en/products/proxmox-virtual-environment/overview) | An open-source virtualization platform for running VMs and LXC containers. |
| <img src="https://cdn.jsdelivr.net/gh/homarr-labs/dashboard-icons/png/proxmox.png" width="30" alt="Proxmox Backup Server logo"> | [Proxmox Backup Server](https://www.proxmox.com/en/products/proxmox-backup-server/overview) | An enterprise backup solution for VMs, containers, and hosts, running as a KubeVirt VM in the cluster. |
| <img src="https://cdn.jsdelivr.net/gh/homarr-labs/dashboard-icons/png/opnsense.png" width="30" alt="OPNsense logo"> | [OPNsense](https://opnsense.org/) | An open-source, FreeBSD-based firewall and routing platform. |
| <img src="https://cdn.jsdelivr.net/gh/homarr-labs/dashboard-icons/png/ansible.png" width="30" alt="Ansible logo"> | [Ansible](https://www.ansible.com/) | An open-source automation tool for configuration management, application deployment, and node provisioning. Manages OPNsense (VLANs, firewall rules, DHCP), the print server and Proxmox/Debian updates in [`ansible/`](ansible/). |
| <img src="https://cdn.jsdelivr.net/gh/homarr-labs/dashboard-icons/png/opentofu.png" width="30" alt="OpenTofu logo"> | [OpenTofu](https://opentofu.org/) | An open-source infrastructure as code tool (Terraform fork) managing Proxmox, Cloudflare, Technitium and Garage, alongside Packer VM templates, in [`terraform/`](terraform/). Garage S3 keys it creates are written straight into Bitwarden Secrets Manager. |
| <img src="https://cdn.jsdelivr.net/gh/homarr-labs/dashboard-icons/png/tailscale.png" width="30" alt="Tailscale logo"> | [Tailscale](https://tailscale.com/) | A zero-config VPN that creates a secure mesh network (tailnet) between your devices and nodes. |
| <img src="https://avatars.githubusercontent.com/u/183037913?s=48&v=4" width="30" alt="Pangolin logo"> | [Pangolin](https://github.com/fosrl/pangolin) | An identity-aware reverse proxy and Zero-Trust networking platform built on WireGuard for secure remote access, running on an external VPS (see `vps/pangolin`). |
| <img src="https://avatars.githubusercontent.com/u/183037913?s=48&v=4" width="30" alt="Newt logo"> | [Newt](https://github.com/fosrl/newt) | Pangolin's tunnel client, running in the cluster as the `homelab-k3s` site so services are reachable through the VPS over WireGuard without opening any ports. |
| <img src="https://cdn.jsdelivr.net/gh/homarr-labs/dashboard-icons/png/gitea.png" width="30" alt="Gitea logo"> | [Gitea](https://gitea.io/) | A painless self-hosted Git service that is fast and easy to use, with Gitea Actions runners for CI. |

### Administration
| Icon | Name | Description |
|------|------|-------------|
| <img src="https://cdn.jsdelivr.net/gh/homarr-labs/dashboard-icons/png/syncthing-dark.png" width="30" alt="Syncthing logo"> | [Syncthing](https://syncthing.net/) | A continuous file synchronization program that synchronizes files between two or more computers. |
| <img src="https://cdn.jsdelivr.net/gh/homarr-labs/dashboard-icons/png/technitium.png" width="30" alt="Technitium logo"> | [Technitium](https://technitium.com/dns/) | An open source authoritative as well as recursive DNS server that can be used for self hosting a DNS server for privacy & security. |

### End User Applications

#### Productivity & Knowledge Management
| Icon | Name | Description |
|------|------|-------------|
| <img src="https://cdn.jsdelivr.net/gh/homarr-labs/dashboard-icons/png/bentopdf.png" width="30" alt="BentoPDF logo"> | [BentoPDF](https://github.com/alam00000/bentopdf) | A privacy-first PDF toolkit that runs in the browser. |
| <img src="https://cdn.jsdelivr.net/gh/homarr-labs/dashboard-icons/png/bytestash.png" width="30" alt="Bytestash logo"> | [Bytestash](https://github.com/jordan-dalby/ByteStash) | A code snippet storage solution written in React & node.js |
| <img src="https://cdn.jsdelivr.net/gh/homarr-labs/dashboard-icons/png/draw-io.png" width="30" alt="draw.io logo"> | [draw.io](https://www.drawio.com/) | A free, open-source diagramming software for creating flowcharts, diagrams, and technical drawings. |
| <img src="https://avatars.githubusercontent.com/u/122929872?s=48&v=4" width="30" alt="Homepage logo"> | [Homepage](https://gethomepage.dev/) | A self-hosted dashboard that allows you to organize your web services and bookmarks in a clean, customizable interface. |
| <img src="https://cdn.jsdelivr.net/gh/homarr-labs/dashboard-icons/png/it-tools.png" width="30" alt="IT-Tools logo"> | [IT-Tools](https://it-tools.tech/) | A collection of handy online tools for developers and people working in IT. |
| <img src="https://avatars.githubusercontent.com/u/192649426?s=48&v=4$0" width="30" alt="Kaneo logo"> | [Kaneo](https://github.com/usekaneo/kaneo) | All you need. Nothing you don't. Open source project management that works for you, not against you. |
| <img src="https://cdn.jsdelivr.net/gh/homarr-labs/dashboard-icons/png/linkwarden.png" width="30" alt="Linkwarden logo"> | [Linkwarden](https://linkwarden.app/) | A self-hosted collaborative bookmark manager to collect, organize and preserve webpages. |
| <img src="https://cdn.jsdelivr.net/gh/homarr-labs/dashboard-icons/png/paperless-ngx.png" width="30" alt="Paperless-ngx logo"> | [Paperless-ngx](https://docs.paperless-ngx.com/) | A community-supported document management system that transforms your physical documents into a searchable online archive. |
| <img src="https://cdn.jsdelivr.net/gh/homarr-labs/dashboard-icons/png/seafile.png" width="30" alt="Seafile logo"> | [Seafile](https://www.seafile.com/en/home/) | A self-hosted file sync and share platform. |
| <img src="https://cdn.jsdelivr.net/gh/homarr-labs/dashboard-icons/png/snipe-it.png" width="30" alt="Snipe-IT logo"> | [Snipe-IT](https://snipeitapp.com/) | An open-source IT asset management system. |
| <img src="https://github.com/remsky.png" width="30" alt="Kokoro logo"> | [Kokoro TTS](https://github.com/remsky/Kokoro-FastAPI) | A self-hosted text-to-speech API serving the Kokoro model with an OpenAI-compatible endpoint. |

#### Media & Content
| Icon | Name | Description |
|------|------|-------------|
| <img src="https://github.com/immich-app.png" width="30" alt="Immich logo"> | [Immich](https://immich.app/) | A high-performance self-hosted photo and video backup solution with features like automatic backup, timeline view, and ML-powered search. |
| <img src="https://github.com/foldergram.png" width="30" alt="Foldergram logo"> | [Foldergram](https://github.com/foldergram/foldergram) | A self-hosted, Instagram-style gallery for browsing photo folders. |
| <img src="https://cdn.jsdelivr.net/gh/homarr-labs/dashboard-icons/png/jellyfin.png" width="30" alt="Jellyfin logo"> | [Jellyfin](https://jellyfin.org/) | The Free Software Media System that puts you in control of managing and streaming your media. |
| <img src="https://cdn.jsdelivr.net/gh/homarr-labs/dashboard-icons/png/metube.png" width="30" alt="MeTube logo"> | [MeTube](https://github.com/alexta69/metube) | A web UI for yt-dlp to download videos from YouTube and other sites. |
| <img src="https://cdn.jsdelivr.net/gh/homarr-labs/dashboard-icons/png/navidrome.png" width="30" alt="Navidrome logo"> | [Navidrome](https://www.navidrome.org/) | A modern self-hosted music server and streamer that gives you freedom to listen to your music collection anywhere. |
| <img src="https://cdn.jsdelivr.net/gh/homarr-labs/dashboard-icons/png/sonarr.png" width="30" alt="Sonarr logo"> | [Sonarr](https://sonarr.tv/) | A PVR for TV shows that monitors, grabs and organizes new episodes. |
| <img src="https://cdn.jsdelivr.net/gh/homarr-labs/dashboard-icons/png/radarr.png" width="30" alt="Radarr logo"> | [Radarr](https://radarr.video/) | A movie collection manager that monitors, grabs and organizes movies. |
| <img src="https://cdn.jsdelivr.net/gh/homarr-labs/dashboard-icons/png/prowlarr.png" width="30" alt="Prowlarr logo"> | [Prowlarr](https://prowlarr.com/) | An indexer manager that syncs indexers to Sonarr and Radarr. |
| <img src="https://cdn.jsdelivr.net/gh/homarr-labs/dashboard-icons/png/seerr.png" width="30" alt="Seerr logo"> | [Seerr](https://github.com/seerr-team/seerr) | A media request manager for Jellyfin users. |
| <img src="https://cdn.jsdelivr.net/gh/homarr-labs/dashboard-icons/png/maintainerr.png" width="30" alt="Maintainerr logo"> | [Maintainerr](https://github.com/Maintainerr/Maintainerr) | A rule-based cleanup tool that removes unwatched media from the library. |
| <img src="https://cdn.jsdelivr.net/gh/homarr-labs/dashboard-icons/png/qbittorrent.png" width="30" alt="qBittorrent logo"> | [qBittorrent](https://www.qbittorrent.org/) | An open-source BitTorrent client, routed through a Gluetun VPN sidecar. |

#### Lifestyle or Personal
| Icon | Name | Description |
|------|------|-------------|
| <img src="https://cdn.jsdelivr.net/gh/homarr-labs/dashboard-icons/png/actual-budget.png" width="30" alt="Actual Budget logo"> | [Actual Budget](https://actualbudget.org/) | A local-first, open-source personal finance tool that helps you manage your money and track spending. |
| <img src="https://cdn.jsdelivr.net/gh/homarr-labs/dashboard-icons/png/actual-budget.png" width="30" alt="Actual MCP logo"> | [Actual MCP](https://github.com/s-stefanov/actual-mcp) | An MCP server that lets AI assistants read and query Actual Budget data. |
| <img src="https://cdn2.steamgriddb.com/icon/10903e7bf25d8788d2fa8409bc964e18/32/256x256.png" width="30" alt="ATS logo"> | [American Truck Simulator](https://github.com/LsHallo/ets2-dedicated-convoy-server) | A dedicated server for hauling freight across the United States with friends. |
| <img src="https://cdn.jsdelivr.net/gh/walkxcode/dashboard-icons/png/discord.png" width="30" alt="Discord logo"> | [Custom Discord Bot](https://github.com/jimmysFedora/random-game-discord-bot) | A bot written in Python for picking a random video game via a simple API request. |
| <img src="https://cdn.jsdelivr.net/gh/homarr-labs/dashboard-icons/png/karakeep.png" width="30" alt="Karakeep logo"> | [Karakeep](https://github.com/karakeep-app/karakeep) | A lightweight personal bookmarking and link-keeping tool. |
