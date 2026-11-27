
#!/usr/bin/env bash

set -Eeuo pipefail

INTERFACE="${1:-}"
IP_ADDRESS="10.10.10.20/24"
DNS_SERVER="10.10.10.10"
DOMAIN="corp.lab"
HOSTNAME="CORP-LNX01"
NETPLAN_FILE="/etc/netplan/99-corp-lab.yaml"

log() {
    printf '[INFO] %s\n' "$1"
}

error() {
    printf '[ERROR] %s\n' "$1" >&2
    exit 1
}

if [[ "${EUID}" -ne 0 ]]; then
    error "Run this script with sudo."
fi

if [[ -z "$INTERFACE" ]]; then
    echo "Usage: sudo $0 <network-interface>"
    echo "Available interfaces:"
    ip -brief link
    exit 1
fi

if ! ip link show "$INTERFACE" >/dev/null 2>&1; then
    error "Network interface '$INTERFACE' does not exist."
fi

if ! command -v netplan >/dev/null 2>&1; then
    error "Netplan is not installed."
fi

if [[ -f "$NETPLAN_FILE" ]]; then
    cp "$NETPLAN_FILE" "${NETPLAN_FILE}.backup.$(date +%Y%m%d%H%M%S)"
fi

log "Setting hostname..."

hostnamectl set-hostname "$HOSTNAME"

log "Configuring static network settings..."

cat > "$NETPLAN_FILE" <<EOF
network:
  version: 2
  ethernets:
    ${INTERFACE}:
      dhcp4: false
      addresses:
        - ${IP_ADDRESS}
      nameservers:
        addresses:
          - ${DNS_SERVER}
        search:
          - ${DOMAIN}
EOF

chmod 600 "$NETPLAN_FILE"

log "Validating Netplan configuration..."

netplan generate

log "Applying network configuration..."

netplan apply

log "Verifying configuration..."

ip -brief address show "$INTERFACE"
resolvectl status "$INTERFACE"

log "Network configuration completed."

