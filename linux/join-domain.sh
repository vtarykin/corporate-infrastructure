
#!/usr/bin/env bash

set -Eeuo pipefail

DOMAIN="corp.lab"
DOMAIN_CONTROLLER="10.10.10.10"
HOSTNAME_FQDN="corp-lnx01.corp.lab"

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

if ! command -v apt-get >/dev/null 2>&1; then
    error "This script requires an Ubuntu/Debian-based system."
fi

log "Checking network connectivity..."

if ! ping -c 2 -W 2 "$DOMAIN_CONTROLLER" >/dev/null 2>&1; then
    error "Domain controller $DOMAIN_CONTROLLER is unreachable."
fi

log "Checking DNS configuration..."

if ! getent hosts "corp-dc01.${DOMAIN}" >/dev/null 2>&1; then
    error "Cannot resolve corp-dc01.${DOMAIN}. Configure DNS to use $DOMAIN_CONTROLLER."
fi

log "Installing domain integration packages..."

export DEBIAN_FRONTEND=noninteractive

apt-get update

apt-get install -y \
    realmd \
    sssd \
    sssd-tools \
    libnss-sss \
    libpam-sss \
    adcli \
    samba-common-bin \
    oddjob \
    oddjob-mkhomedir \
    packagekit \
    krb5-user

log "Configuring hostname..."

hostnamectl set-hostname "$HOSTNAME_FQDN"

log "Discovering Active Directory domain..."

realm discover "$DOMAIN" ||
    error "Domain discovery failed. Check DNS and network connectivity."

printf '\n'
read -r -p "Enter an authorized domain account (e.g. Administrator): " DOMAIN_USER

if [[ -z "$DOMAIN_USER" ]]; then
    error "Domain account cannot be empty."
fi

log "Joining Active Directory domain..."

realm join \
    --verbose \
    --user="$DOMAIN_USER" \
    "$DOMAIN"

log "Enabling automatic home directory creation..."

pam-auth-update --enable mkhomedir

log "Enabling SSSD..."

systemctl enable --now sssd

log "Verifying domain membership..."

realm list

log "Checking domain identity lookup..."

if ! getent passwd "${DOMAIN_USER}@${DOMAIN}" >/dev/null 2>&1; then
    log "User lookup was not successful. Check SSSD and domain account settings."
else
    log "Domain user lookup successful."
fi

printf '\n'
log "Domain join procedure completed."
log "Review the output of 'realm list' and 'systemctl status sssd'."

