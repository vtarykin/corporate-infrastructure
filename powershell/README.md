
# PowerShell Automation Scripts

## English

This directory contains PowerShell scripts for automating routine Active Directory, DNS, DHCP, user management, and infrastructure monitoring tasks.

### Scripts

| Script | Purpose |
|---|---|
| `Configure-ADStructure.ps1` | Creates organizational units and security groups |
| `Configure-DNS.ps1` | Configures the DNS zone and host records |
| `Configure-DHCP.ps1` | Creates and configures the DHCP scope |
| `New-ADUsers.ps1` | Creates sample Active Directory user accounts |
| `Get-InfrastructureStatus.ps1` | Collects infrastructure status information |

### Requirements

- Windows Server 2025
- PowerShell 5.1 or later
- Active Directory PowerShell module
- DHCP and DNS Server management tools
- Appropriate administrative privileges

### Execution

Run PowerShell as Administrator.

Example:

```powershell
Set-ExecutionPolicy -Scope Process -ExecutionPolicy Bypass

.\Configure-ADStructure.ps1
.\Configure-DNS.ps1
.\Configure-DHCP.ps1
.\New-ADUsers.ps1
.\Get-InfrastructureStatus.ps1
```

Run scripts individually and verify their output before proceeding to the next step.

### Important

- Review each script before execution.
- Run domain configuration scripts on the domain controller unless otherwise specified.
- Do not use production credentials in the lab.
- Back up existing configuration before making changes.
- Test scripts in an isolated environment.

## Русский

В этом каталоге находятся PowerShell-скрипты для автоматизации типовых задач Active Directory, DNS, DHCP, управления пользователями и мониторинга инфраструктуры.

### Скрипты

| Скрипт | Назначение |
|---|---|
| `Configure-ADStructure.ps1` | Создание организационных подразделений и групп безопасности |
| `Configure-DNS.ps1` | Настройка DNS-зоны и записей узлов |
| `Configure-DHCP.ps1` | Создание и настройка DHCP-области |
| `New-ADUsers.ps1` | Создание тестовых учетных записей Active Directory |
| `Get-InfrastructureStatus.ps1` | Сбор информации о состоянии инфраструктуры |

### Требования

- Windows Server 2025
- PowerShell 5.1 или новее
- Модуль PowerShell для Active Directory
- Средства управления DNS Server и DHCP Server
- Соответствующие административные привилегии

### Запуск

Откройте PowerShell от имени администратора.

Пример:

```powershell
Set-ExecutionPolicy -Scope Process -ExecutionPolicy Bypass

.\Configure-ADStructure.ps1
.\Configure-DNS.ps1
.\Configure-DHCP.ps1
.\New-ADUsers.ps1
.\Get-InfrastructureStatus.ps1
```

Запускайте скрипты по отдельности и проверяйте результат перед переходом к следующему шагу.

### Важные замечания

- Проверяйте содержимое каждого скрипта перед запуском.
- Скрипты настройки домена запускайте на контроллере домена, если не указано иное.
- Не используйте рабочие учетные данные в лабораторной среде.
- Создавайте резервные копии конфигурации перед изменениями.
- Проверяйте скрипты в изолированной среде.

