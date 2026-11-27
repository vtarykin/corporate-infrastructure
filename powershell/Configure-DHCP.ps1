[CmdletBinding()]
param(
    [string]$ScopeName = "CORP-LAN",
    [string]$StartRange = "10.10.10.100",
    [string]$EndRange = "10.10.10.200",
    [string]$SubnetMask = "255.255.255.0",
    [string]$DnsServer = "10.10.10.10",
    [string]$DnsDomain = "corp.lab"
)

$ErrorActionPreference = "Stop"

Import-Module DhcpServer

$scopeId = [System.Net.IPAddress]::Parse("10.10.10.0")
$startIP = [System.Net.IPAddress]::Parse($StartRange)
$endIP = [System.Net.IPAddress]::Parse($EndRange)
$maskIP = [System.Net.IPAddress]::Parse($SubnetMask)
$dnsIP = [System.Net.IPAddress]::Parse($DnsServer)

Write-Host "Checking DHCP service..." -ForegroundColor Cyan

$service = Get-Service -Name DHCPServer
if ($service.Status -ne "Running") {
    Start-Service DHCPServer
}

Write-Host "Checking DHCP authorization..." -ForegroundColor Cyan

$serverFqdn = "$env:COMPUTERNAME.$DnsDomain"

$authorization = Get-DhcpServerInDC |
    Where-Object { $_.DnsName -eq $serverFqdn }

if ($null -eq $authorization) {
    Add-DhcpServerInDC `
        -DnsName $serverFqdn `
        -IPAddress $DnsServer

    Write-Host "[AUTHORIZED] $serverFqdn" -ForegroundColor Green
}
else {
    Write-Host "[EXISTS] DHCP authorization found." -ForegroundColor Yellow
}

$scope = Get-DhcpServerv4Scope -ScopeId $scopeId -ErrorAction SilentlyContinue

if ($null -eq $scope) {
    Add-DhcpServerv4Scope `
        -Name $ScopeName `
        -StartRange $startIP `
        -EndRange $endIP `
        -SubnetMask $maskIP `
        -State Active

    Write-Host "[CREATED] DHCP scope $ScopeName" -ForegroundColor Green
}
else {
    if (
        $scope.StartRange -ne $startIP -or
        $scope.EndRange -ne $endIP -or
        $scope.SubnetMask -ne $maskIP
    ) {
        throw "An existing DHCP scope has different address ranges. Review it manually before making changes."
    }

    if ($scope.State -ne "Active") {
        Set-DhcpServerv4Scope `
            -ScopeId $scopeId `
            -State Active
    }

    Write-Host "[EXISTS] DHCP scope $ScopeName" -ForegroundColor Yellow
}

Set-DhcpServerv4OptionValue `
    -ScopeId $scopeId `
    -DnsServer $dnsIP `
    -DnsDomain $DnsDomain

Write-Host "`nDHCP configuration completed." -ForegroundColor Cyan

Get-DhcpServerv4Scope -ScopeId $scopeId |
    Format-List ScopeId, Name, StartRange, EndRange, SubnetMask, State

Write-Host "Configured DHCP options:" -ForegroundColor Cyan

Get-DhcpServerv4OptionValue -ScopeId $scopeId |
    Format-Table OptionId, Name, Value -AutoSize

