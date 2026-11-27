[CmdletBinding()]
param(
    [string]$ZoneName = "corp.lab",
    [string]$DomainController = "CORP-DC01",
    [string]$DomainControllerIP = "10.10.10.10",
    [string]$LinuxServer = "CORP-LNX01",
    [string]$LinuxServerIP = "10.10.10.20"
)

$ErrorActionPreference = "Stop"

Import-Module DnsServer

Write-Host "Checking DNS service..." -ForegroundColor Cyan

$dnsService = Get-Service -Name DNS
if ($dnsService.Status -ne "Running") {
    Start-Service -Name DNS
}

$zone = Get-DnsServerZone -Name $ZoneName -ErrorAction SilentlyContinue

if ($null -eq $zone) {
    Add-DnsServerPrimaryZone `
        -Name $ZoneName `
        -ReplicationScope "Domain"

    Write-Host "[CREATED] DNS zone: $ZoneName" -ForegroundColor Green
}
else {
    Write-Host "[EXISTS] DNS zone: $ZoneName" -ForegroundColor Yellow
}

$records = @(
    @{
        Name = $DomainController
        IP = $DomainControllerIP
    },
    @{
        Name = $LinuxServer
        IP = $LinuxServerIP
    }
)

foreach ($record in $records) {
    $existing = Get-DnsServerResourceRecord `
        -ZoneName $ZoneName `
        -Name $record.Name `
        -RRType A `
        -ErrorAction SilentlyContinue

    $matchingRecord = $existing | Where-Object {
        $_.RecordData.IPv4Address.IPAddressToString -eq $record.IP
    }

    if ($null -eq $matchingRecord) {
        Add-DnsServerResourceRecordA `
            -ZoneName $ZoneName `
            -Name $record.Name `
            -IPv4Address $record.IP `
            -TimeToLive 01:00:00

        Write-Host "[CREATED] $($record.Name).$ZoneName -> $($record.IP)" -ForegroundColor Green
    }
    else {
        Write-Host "[EXISTS] $($record.Name).$ZoneName -> $($record.IP)" -ForegroundColor Yellow
    }
}

Write-Host "`nDNS configuration completed." -ForegroundColor Cyan

Write-Host "`nConfigured A records:" -ForegroundColor Cyan

Get-DnsServerResourceRecord -ZoneName $ZoneName -RRType A |
    Select-Object HostName,
        @{Name = "IPv4Address"; Expression = {
            $_.RecordData.IPv4Address.IPAddressToString
        }} |
    Format-Table -AutoSize

