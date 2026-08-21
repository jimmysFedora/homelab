#!/usr/bin/env bash
set -euo pipefail

# ─────────────────────────────────────────────
#  create-sealed-secret.sh
#  Generates a SealedSecret YAML from a .env file
# ─────────────────────────────────────────────

RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
CYAN='\033[0;36m'
BOLD='\033[1m'
RESET='\033[0m'

info()    { echo -e "${CYAN}${BOLD}[INFO]${RESET}  $*"; }
success() { echo -e "${GREEN}${BOLD}[OK]${RESET}    $*"; }
warn()    { echo -e "${YELLOW}${BOLD}[WARN]${RESET}  $*"; }
error()   { echo -e "${RED}${BOLD}[ERROR]${RESET} $*" >&2; }

# ── dependency checks ────────────────────────
for cmd in kubectl kubeseal; do
  if ! command -v "$cmd" &>/dev/null; then
    error "'$cmd' is not installed or not in PATH."
    exit 1
  fi
done

echo ""
echo -e "${BOLD}╔══════════════════════════════════════════╗${RESET}"
echo -e "${BOLD}║        Sealed Secret Generator           ║${RESET}"
echo -e "${BOLD}╚══════════════════════════════════════════╝${RESET}"
echo ""

# ── prompt: env file ────────────────────────
while true; do
  read -rp "$(echo -e "${BOLD}Enter the path to your .env file${RESET} (e.g. secrets.env): ")" ENV_FILE
  if [[ -f "$ENV_FILE" ]]; then
    success "Found env file: $ENV_FILE"
    break
  else
    error "File '$ENV_FILE' not found. Please try again."
  fi
done

# ── prompt: secret name ──────────────────────
while true; do
  read -rp "$(echo -e "${BOLD}Enter the secret name${RESET} (e.g. homepage): ")" SECRET_NAME
  if [[ -n "$SECRET_NAME" ]]; then
    break
  else
    warn "Secret name cannot be empty."
  fi
done

# ── prompt: namespace ────────────────────────
read -rp "$(echo -e "${BOLD}Enter the namespace${RESET} [default]: ")" NAMESPACE
NAMESPACE="${NAMESPACE:-default}"

# ── derived filenames ────────────────────────
RAW_SECRET_FILE="${SECRET_NAME}-secret.yaml"
SEALED_SECRET_FILE="${SECRET_NAME}-sealed-secret.yaml"

echo ""
info "Configuration summary:"
echo -e "  Env file       : ${CYAN}${ENV_FILE}${RESET}"
echo -e "  Secret name    : ${CYAN}${SECRET_NAME}-secrets${RESET}"
echo -e "  Namespace      : ${CYAN}${NAMESPACE}${RESET}"
echo -e "  Temp secret    : ${CYAN}${RAW_SECRET_FILE}${RESET}"
echo -e "  Output file    : ${GREEN}${BOLD}${SEALED_SECRET_FILE}${RESET}"
echo ""

read -rp "$(echo -e "${BOLD}Proceed?${RESET} [Y/n]: ")" CONFIRM
CONFIRM="${CONFIRM:-Y}"
if [[ ! "$CONFIRM" =~ ^[Yy]$ ]]; then
  warn "Aborted."
  exit 0
fi

echo ""

# ── step 1: create raw k8s secret (dry-run) ──
info "Generating raw Kubernetes secret (dry-run)..."
kubectl create secret generic "${SECRET_NAME}-secrets" \
  --from-env-file="$ENV_FILE" \
  --namespace="$NAMESPACE" \
  --dry-run=client -o yaml > "$RAW_SECRET_FILE"
success "Created $RAW_SECRET_FILE"

# ── step 2: seal the secret ──────────────────
info "Sealing secret with kubeseal..."
kubeseal -f "$RAW_SECRET_FILE" -w "$SEALED_SECRET_FILE"
success "Created ${SEALED_SECRET_FILE}"

# ── step 3: optionally clean up raw secret ──
echo ""
read -rp "$(echo -e "${BOLD}Delete the temporary raw secret file${RESET} (${RAW_SECRET_FILE})? [y/N]: ")" CLEANUP
CLEANUP="${CLEANUP:-N}"
if [[ "$CLEANUP" =~ ^[Yy]$ ]]; then
  rm -f "$RAW_SECRET_FILE"
  success "Cleaned up $RAW_SECRET_FILE"
else
  warn "Kept $RAW_SECRET_FILE — contains plaintext secrets, handle with care!"
fi

echo ""
echo -e "${GREEN}${BOLD}✔ Done!${RESET} Your sealed secret is ready:"
echo -e "  ${BOLD}${SEALED_SECRET_FILE}${RESET}"
echo ""
echo -e "Apply it with:"
echo -e "  ${CYAN}kubectl apply -f ${SEALED_SECRET_FILE}${RESET}"
echo ""