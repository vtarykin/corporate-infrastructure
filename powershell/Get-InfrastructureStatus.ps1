[CmdletBinding()]
param(
    [string]$DomainName = "corp.lab",
    [string]$DnsZone = "corp.lab",
    [string]$DhcpScope = "10.10.10.0"
)

$ErrorActionPreference = "Continue"

Import-Module ActiveDirectory
Import-Module DnsServer
Import-Module DhcpServer

$results = [System.Collections.Generic.List[PSCustomObject]]::new()

function Add-Check {
    param(
        [string]$Component,
        [string]$Name,
        [string]$Status,
        [string]$Details
    )

    $results.Add([PSCustomObject]@{
        Component = $Component
        Name      = $Name
        Status    = $Status
        Details   = $Details
    })
}

Write-Host "`n=== CORPORATE INFRASTRUCTURE HEALTH CHECK ===" -ForegroundColor Cyan

# Operating system
$os = Get-CimInstance Win32_OperatingSystem -ErrorAction SilentlyContinue

if ($os) {
    Add-Check "System" "Operating System" "OK" $os.Caption
}

# Network configuration
$network = Get-NetIPAddress -AddressFamily IPv4 -ErrorAction SilentlyContinue |
    Where-Object {
        $_.IPAddress -notlike "127.*" -and
        $_.IPAddress -notlike "169.254.*"
    }

foreach ($interface in $network) {
    Add-Check `
        "Network" `
        $interface.InterfaceAlias `
        "OK" `
        "$($interface.IPAddress)/$($interface.PrefixLength)"
}

# Windows services
$services = @(
    "NTDS",
    "DNS",
    "DHCPServer",
    "Netlogon",
    "KDC",
    "W32Time",
    "LanmanServer"
)

foreach ($serviceName in $services) {
    $service = Get-Service -Name $serviceName -ErrorAction SilentlyContinue

    if ($null -eq $service) {
        Add-Check "Service" $serviceName "NOT INSTALLED" "Service not found"
        continue
    }

    $status = if ($service.Status -eq "Running") {
        "OK"
    }
    else {
        "WARNING"
    }

    Add-Check "Service" $serviceName $status $service.Status.ToString()
}

# Active Directory
try {
    $domain = Get-ADDomain -Identity $DomainName -ErrorAction Stop

    Add-Check `
        "Active Directory" `
        "Domain" `
        "OK" `
        $domain.DNSRoot

    $domainController = Get-ADDomainController -Discover -DomainName $DomainName

    Add-Check `
        "Active Directory" `
        "Domain Controller" `
        "OK" `
        $domainController.HostName

    $usersCount = (Get-ADUser -Filter *).Count
    $computersCount = (Get-ADComputer -Filter *).Count
    $groupsCount = (Get-ADGroup -Filter *).Count

    Add-Check "Active Directory" "Users" "OK" "$usersCount objects"
    Add-Check "Active Directory" "Computers" "OK" "$computersCount objects"
    Add-Check "Active Directory" "Groups" "OK" "$groupsCount objects"
}
catch {
    Add-Check "Active Directory" "Domain health" "ERROR" $_.Exception.Message
}

# DNS
try {
    $zone = Get-DnsServerZone -Name $DnsZone -ErrorAction Stop

    Add-Check `
        "DNS" `
        "Zone $DnsZone" `
        "OK" `
        "Zone type: $($zone.ZoneType)"
}
catch {
    Add-Check "DNS" "Zone $DnsZone" "ERROR" $_.Exception.Message
}

# DHCP
try {
    $scope = Get-DhcpServerv4Scope `
        -ScopeId $DhcpScope `
        -ErrorAction Stop

    Add-Check `
        "DHCP" `
        "Scope $DhcpScope" `
        $scope.State.ToString().ToUpper() `
        "$($scope.StartRange) - $($scope.EndRange)"

    $leases = Get-DhcpServerv4Lease `
        -ScopeId $DhcpScope `
        -ErrorAction Stop

    Add-Check `
        "DHCP" `
        "Active leases" `
        "OK" `
        "$($leases.Count) leases"
}
catch {
    Add-Check "DHCP" "Scope $DhcpScope" "ERROR" $_.Exception.Message
}

# DNS resolution
try {
    $dnsResult = Resolve-DnsName `
        -Name "CORP-DC01.$DomainName" `
        -Type A `
        -ErrorAction Stop

    $ipAddress = ($dnsResult |
        Where-Object { $_.Type -eq "A" } |
        Select-Object -First 1).IPAddress

    Add-Check "DNS" "Domain controller resolution" "OK" $ipAddress
}
catch {
    Add-Check "DNS" "Domain controller resolution" "ERROR" $_.Exception.Message
}

# Output
Write-Host "`n=== HEALTH CHECK RESULTS ===" -ForegroundColor Cyan

$results |
    Format-Table Component, Name, Status, Details -AutoSize -Wrap

$failed = @($results | Where-Object {
    $_.Status -in @("ERROR", "WARNING", "NOT INSTALLED")
})

$reportPath = Join-Path `
    $PSScriptRoot `
    "infrastructure-status.csv"

$results | Export-Csv `
    -Path $reportPath `
    -NoTypeInformation `
    -Encoding UTF8

Write-Host "`nReport saved to: $reportPath" -ForegroundColor Cyan

if ($failed.Count -gt 0) {
    Write-Host "Issues detected: $($failed.Count)" -ForegroundColor Yellow
}
else {
    Write-Host "All checked components are operational." -ForegroundColor Green
}

