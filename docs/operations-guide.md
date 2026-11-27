
# Infrastructure Operations Guide

## English

This document describes routine administration and operational procedures for the Corporate Infrastructure Lab.

### Domain Controller

The domain controller `CORP-DC01` provides Active Directory Domain Services, DNS, and DHCP.

Useful PowerShell commands:

```powershell
# Check domain information
Get-ADDomain

# List domain controllers
Get-ADDomainController -Filter *

# List organizational units
Get-ADOrganizationalUnit -Filter *

# List domain users
Get-ADUser -Filter * | Select-Object Name, SamAccountName

# Check DNS records
Get-DnsServerResourceRecord -ZoneName "corp.lab"

# Check DHCP scopes
Get-DhcpServerv4Scope

# Check critical services
Get-Service NTDS, DNS, DHCPServer, Netlogon
```

### Windows Client

Useful commands on `CORP-WS01`:

```powershell
# Check domain membership
systeminfo | findstr /B /C:"Domain"

# Check DNS configuration
ipconfig /all

# Request a DHCP lease
ipconfig /release
ipconfig /renew

# Test domain controller connectivity
Test-Connection CORP-DC01

# Verify domain controller discovery
nltest /dsgetdc:corp.lab

# Update Group Policy
gpupdate /force

# Display applied policies
gpresult /r
```

### Linux Server

Useful commands on `CORP-LNX01`:

```bash
# Check hostname
hostnamectl

# Check network configuration
ip addr
ip route

# Check DNS resolution
resolvectl status
resolvectl query corp.lab

# Check domain membership
realm list

# Check SSSD status
systemctl status sssd

# Check domain user resolution
getent passwd john.smith

# Check Kerberos tickets
klist
```

### Operational recommendations

- Check domain controller health regularly.
- Verify DNS and DHCP service availability.
- Review failed authentication events.
- Monitor disk space and system resources.
- Back up Active Directory and important configuration files.
- Document configuration changes.

## Русский

Документ описывает типовые процедуры администрирования и эксплуатации лабораторной корпоративной инфраструктуры.

### Контроллер домена

Контроллер домена `CORP-DC01` предоставляет службы Active Directory Domain Services, DNS и DHCP.

Полезные команды PowerShell:

```powershell
# Проверка информации о домене
Get-ADDomain

# Список контроллеров домена
Get-ADDomainController -Filter *

# Список организационных подразделений
Get-ADOrganizationalUnit -Filter *

# Список пользователей домена
Get-ADUser -Filter * | Select-Object Name, SamAccountName

# Проверка DNS-записей
Get-DnsServerResourceRecord -ZoneName "corp.lab"

# Проверка DHCP-областей
Get-DhcpServerv4Scope

# Проверка основных служб
Get-Service NTDS, DNS, DHCPServer, Netlogon
```

### Windows-клиент

Полезные команды на `CORP-WS01`:

```powershell
# Проверка членства в домене
systeminfo | findstr /B /C:"Domain"

# Проверка конфигурации DNS
ipconfig /all

# Обновление DHCP-аренды
ipconfig /release
ipconfig /renew

# Проверка соединения с контроллером домена
Test-Connection CORP-DC01

# Проверка обнаружения контроллера домена
nltest /dsgetdc:corp.lab

# Обновление групповых политик
gpupdate /force

# Просмотр примененных политик
gpresult /r
```

### Linux-сервер

Полезные команды на `CORP-LNX01`:

```bash
# Проверка имени узла
hostnamectl

# Проверка сетевой конфигурации
ip addr
ip route

# Проверка DNS
resolvectl status
resolvectl query corp.lab

# Проверка членства в домене
realm list

# Проверка состояния SSSD
systemctl status sssd

# Проверка разрешения доменного пользователя
getent passwd john.smith

# Проверка билетов Kerberos
klist
```

### Рекомендации по эксплуатации

- Регулярно проверять состояние контроллера домена.
- Контролировать доступность DNS и DHCP.
- Проверять события неудачной аутентификации.
- Контролировать свободное место и системные ресурсы.
- Создавать резервные копии Active Directory и важных конфигурационных файлов.
- Документировать изменения конфигурации.

