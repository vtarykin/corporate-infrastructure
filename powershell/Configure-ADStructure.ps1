[CmdletBinding()]
param(
    [string]$DomainDN = "DC=corp,DC=lab"
)

$ErrorActionPreference = "Stop"

Import-Module ActiveDirectory

$domain = Get-ADDomain
if ($domain.DistinguishedName -ne $DomainDN) {
    throw "Domain mismatch. Expected '$DomainDN', found '$($domain.DistinguishedName)'."
}

$ous = @(
    @{ Name = "Corporate"; Parent = $DomainDN },
    @{ Name = "Users"; Parent = "OU=Corporate,$DomainDN" },
    @{ Name = "Groups"; Parent = "OU=Corporate,$DomainDN" },
    @{ Name = "Workstations"; Parent = "OU=Corporate,$DomainDN" },
    @{ Name = "Servers"; Parent = $DomainDN },
    @{ Name = "Admins"; Parent = $DomainDN }
)

foreach ($ou in $ous) {
    $dn = "OU=$($ou.Name),$($ou.Parent)"

    $existing = Get-ADOrganizationalUnit `
        -LDAPFilter "(distinguishedName=$dn)" `
        -ErrorAction SilentlyContinue

    if ($null -eq $existing) {
        New-ADOrganizationalUnit `
            -Name $ou.Name `
            -Path $ou.Parent `
            -ProtectedFromAccidentalDeletion $true

        Write-Host "[CREATED] OU=$($ou.Name)" -ForegroundColor Green
    }
    else {
        Write-Host "[EXISTS] OU=$($ou.Name)" -ForegroundColor Yellow
    }
}

$groups = @(
    @{ Name = "GG-IT-Admins"; Description = "IT administration" },
    @{ Name = "GG-Employees"; Description = "Standard employee access" },
    @{ Name = "GG-FileShare-Read"; Description = "Read access to shared files" },
    @{ Name = "GG-FileShare-Modify"; Description = "Modify access to shared files" }
)

$groupsOU = "OU=Groups,OU=Corporate,$DomainDN"

foreach ($group in $groups) {
    $existing = Get-ADGroup `
        -Filter "Name -eq '$($group.Name)'" `
        -SearchBase $groupsOU `
        -ErrorAction SilentlyContinue

    if ($null -eq $existing) {
        New-ADGroup `
            -Name $group.Name `
            -SamAccountName $group.Name `
            -GroupCategory Security `
            -GroupScope Global `
            -Path $groupsOU `
            -Description $group.Description

        Write-Host "[CREATED] Group=$($group.Name)" -ForegroundColor Green
    }
    else {
        Write-Host "[EXISTS] Group=$($group.Name)" -ForegroundColor Yellow
    }
}

Write-Host "`nActive Directory structure configuration completed." -ForegroundColor Cyan

