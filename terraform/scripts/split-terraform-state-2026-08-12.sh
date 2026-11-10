#!/usr/bin/env bash
set -euo pipefail

TF_BIN="${TF_BIN:-terraform}"
ROOT_DIR="$(pwd)"

SOURCE_STATE="${ROOT_DIR}/terraform.tfstate"
AUTHENTIK_STATE="${ROOT_DIR}/environments/homelab/authentik/terraform.tfstate"
CLOUDFLARE_STATE="${ROOT_DIR}/environments/homelab/cloudflare/terraform.tfstate"
PROXMOX_STATE="${ROOT_DIR}/environments/homelab/proxmox/terraform.tfstate"

BACKUP_DIR="${HOME}/homelab-state-archive/state-split-$(date +%Y%m%d-%H%M%S)"

authentik_resources=(
  "data.authentik_certificate_key_pair.default"
  "data.authentik_flow.default-authorization-flow"
  "data.authentik_flow.default-invalidation-flow"
  "authentik_application.homepage"
  "authentik_application.proxmox-ve"
  "authentik_provider_oauth2.proxmox-ve"
  "authentik_provider_proxy.homepage"
)

cloudflare_resources=(
  "cloudflare_dns_record.pangolin_vps"
  "cloudflare_dns_record.pangolin_vps_api"
  "cloudflare_dns_record.srv_minecraft"
  "cloudflare_dns_record.wildcard"
)

proxmox_resources=(
  "proxmox_lxc.tailscale"
  "proxmox_lxc.technitium"
  "proxmox_vm_qemu.docker-nv-1"
  "proxmox_vm_qemu.docker-prod-1"
  "proxmox_vm_qemu.gaming"
  "proxmox_vm_qemu.opnsense"
  "proxmox_vm_qemu.pbs"
  "proxmox_vm_qemu.photo"
  "proxmox_vm_qemu.school"
)

if [[ ! -f "$SOURCE_STATE" ]]; then
  echo "ERROR: Cannot find source state: $SOURCE_STATE"
  echo "Run this script from the terraform/ directory."
  exit 1
fi

for dir in \
  "${ROOT_DIR}/environments/homelab/authentik" \
  "${ROOT_DIR}/environments/homelab/cloudflare" \
  "${ROOT_DIR}/environments/homelab/proxmox"
do
  if [[ ! -d "$dir" ]]; then
    echo "ERROR: Missing directory: $dir"
    exit 1
  fi
done

if [[ -e "$AUTHENTIK_STATE" || -e "$CLOUDFLARE_STATE" || -e "$PROXMOX_STATE" ]]; then
  echo "ERROR: A destination state file already exists."
  echo "Refusing to overwrite it:"
  echo "  $AUTHENTIK_STATE"
  echo "  $CLOUDFLARE_STATE"
  echo "  $PROXMOX_STATE"
  exit 1
fi

mkdir -p "$BACKUP_DIR"
cp "$SOURCE_STATE" "$BACKUP_DIR/terraform.tfstate.before-split"

if [[ -f "${ROOT_DIR}/terraform.tfstate.backup" ]]; then
  cp "${ROOT_DIR}/terraform.tfstate.backup" \
    "$BACKUP_DIR/terraform.tfstate.backup.before-split"
fi

echo "Created backup:"
echo "  $BACKUP_DIR"
echo
echo "This will move:"
echo "  ${#authentik_resources[@]} Authentik state entries"
echo "  ${#cloudflare_resources[@]} Cloudflare state entries"
echo "  ${#proxmox_resources[@]} Proxmox state entries"
echo
read -r -p "Type 'move-state' to continue: " confirmation

if [[ "$confirmation" != "move-state" ]]; then
  echo "Cancelled. No state was moved."
  exit 0
fi

move_resources() {
  local destination_state="$1"
  shift
  local resources=("$@")

  for resource in "${resources[@]}"; do
    echo "Moving: $resource"
    "$TF_BIN" state mv \
      -state="$SOURCE_STATE" \
      -state-out="$destination_state" \
      "$resource" \
      "$resource"
  done
}

echo
echo "Moving Authentik state..."
move_resources "$AUTHENTIK_STATE" "${authentik_resources[@]}"

echo
echo "Moving Cloudflare state..."
move_resources "$CLOUDFLARE_STATE" "${cloudflare_resources[@]}"

echo
echo "Moving Proxmox state..."
move_resources "$PROXMOX_STATE" "${proxmox_resources[@]}"

echo
echo "State split complete."
echo
echo "Remaining resources in old root state:"
"$TF_BIN" state list -state="$SOURCE_STATE" || true

echo
echo "New Authentik state:"
"$TF_BIN" state list -state="$AUTHENTIK_STATE"

echo
echo "New Cloudflare state:"
"$TF_BIN" state list -state="$CLOUDFLARE_STATE"

echo
echo "New Proxmox state:"
"$TF_BIN" state list -state="$PROXMOX_STATE"

echo
echo "Next: run terraform plan in each component directory."
