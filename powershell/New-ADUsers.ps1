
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

$usersOU = "OU=Users,OU=Corporate,$DomainDN"

$ou = Get-ADOrganizationalUnit `
    -Identity $usersOU `
    -ErrorAction SilentlyContinue

if ($null -eq $ou) {
    throw "Users OU does not exist. Run Configure-ADStructure.ps1 first."
}

$employeesGroup = Get-ADGroup `
    -Identity "GG-Employees" `
    -ErrorAction SilentlyContinue

if ($null -eq $employeesGroup) {
    throw "GG-Employees group does not exist. Run Configure-ADStructure.ps1 first."
}

$users = @(
    @{
        GivenName = "John"
        Surname = "Smith"
        SamAccountName = "john.smith"
        Department = "IT"
        Title = "IT Specialist"
    },
    @{
        GivenName = "Jane"
        Surname = "Doe"
        SamAccountName = "jane.doe"
        Department = "Finance"
        Title = "Financial Analyst"
    },
    @{
        GivenName = "Alex"
        Surname = "Brown"
        SamAccountName = "alex.brown"
        Department = "HR"
        Title = "HR Specialist"
    }
)

foreach ($user in $users) {
    $existing = Get-ADUser `
        -Filter "SamAccountName -eq '$($user.SamAccountName)'" `
        -ErrorAction SilentlyContinue

    if ($null -ne $existing) {
        Write-Host "[EXISTS] $($user.SamAccountName)" -ForegroundColor Yellow
        continue
    }

    $password = Read-Host `
        "Enter initial password for $($user.SamAccountName)" `
        -AsSecureString

    if ($password.Length -lt 12) {
        Write-Warning "Password should contain at least 12 characters. Account creation skipped."
        continue
    }

    New-ADUser `
        -Name "$($user.GivenName) $($user.Surname)" `
        -GivenName $user.GivenName `
        -Surname $user.Surname `
        -SamAccountName $user.SamAccountName `
        -UserPrincipalName "$($user.SamAccountName)@$($domain.DNSRoot)" `
        -Path $usersOU `
        -Department $user.Department `
        -Title $user.Title `
        -AccountPassword $password `
        -Enabled $true `
        -ChangePasswordAtLogon $true

    Add-ADGroupMember `
        -Identity $employeesGroup `
        -Members $user.SamAccountName

    Write-Host "[CREATED] $($user.SamAccountName)" -ForegroundColor Green
}

Write-Host "`nUser provisioning completed." -ForegroundColor Cyan

