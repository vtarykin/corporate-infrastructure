
#!/usr/bin/env bash

set -u

DOMAIN="corp.lab"
DOMAIN_CONTROLLER="10.10.10.10"
DOMAIN_CONTROLLER_FQDN="corp-dc01.corp.lab"

PASS=0
FAIL=0
WARN=0

check() {
    local description="$1"
    shift

    if "$@" >/dev/null 2>&1; then
        printf '[PASS] %s\n' "$description"
        ((PASS += 1))
    else
        printf '[FAIL] %s\n' "$description"
        ((FAIL += 1))
    fi
}

warning() {
    printf '[WARN] %s\n' "$1"
    ((WARN += 1))
}

printf '========================================\n'
printf ' CORPORATE DOMAIN HEALTH CHECK\n'
printf '========================================\n\n'

printf '%s\n' "1. Network connectivity"

check "Network interface is configured" ip -brief address show

check "Domain controller is reachable" \
    ping -c 2 -W 2 "$DOMAIN_CONTROLLER"

printf '\n%s\n' "2. DNS configuration"

check "Domain controller DNS resolution" \
    getent hosts "$DOMAIN_CONTROLLER_FQDN"

check "Domain name resolution" \
    getent hosts "$DOMAIN"

printf '\n%s\n' "3. Active Directory integration"

if command -v realm >/dev/null 2>&1; then
    check "Domain membership" realm list
else
    warning "realmd is not installed."
fi

if command -v sssctl >/dev/null 2>&1; then
    check "SSSD configuration" sssctl config-check
    check "SSSD domain status" sssctl domain-status "$DOMAIN"
else
    warning "SSSD tools are not installed."
fi

check "SSSD service is running" \
    systemctl is-active sssd

printf '\n%s\n' "4. Kerberos authentication"

if command -v klist >/dev/null 2>&1; then
    if klist -s; then
        printf '[PASS] Kerberos ticket is available\n'
        ((PASS += 1))
    else
        warning "No active Kerberos ticket. Authenticate with kinit to test."
    fi
else
    warning "Kerberos utilities are not installed."
fi

printf '\n%s\n' "5. Domain account lookup"

if command -v getent >/dev/null 2>&1; then
    printf 'Enter a domain username to test (or press Enter to skip): '
    read -r DOMAIN_USER

    if [[ -n "$DOMAIN_USER" ]]; then
        check "Domain user lookup" \
            getent passwd "${DOMAIN_USER}@${DOMAIN}"
    else
        warning "Domain user lookup skipped."
    fi
fi

printf '\n========================================\n'
printf ' RESULTS\n'
printf '========================================\n'
printf 'Passed:   %s\n' "$PASS"
printf 'Failed:   %s\n' "$FAIL"
printf 'Warnings: %s\n' "$WARN"
printf '========================================\n'

if (( FAIL > 0 )); then
    exit 1
fi

exit 0

