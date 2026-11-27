
# Corporate Infrastructure Lab

**Windows Server 2025 · Active Directory · DNS · DHCP · Ubuntu Server · PowerShell · Bash**

## English

A virtual corporate network built in VMware Workstation. The lab includes a Windows Server domain controller, a Windows workstation, and an Ubuntu server.

The main focus is on setting up Active Directory, configuring network services, joining Windows and Linux machines to the domain, and automating routine administration tasks.

### Infrastructure

| Hostname | OS | Role | IP address |
|---|---|---|---|
| CORP-DC01 | Windows Server 2025 | Domain Controller, DNS, DHCP | 10.10.10.10 |
| CORP-WS01 | Windows 11 | Domain workstation | DHCP |
| CORP-LNX01 | Ubuntu Server 24.04 | Linux domain member | 10.10.10.20 |

- Domain: `corp.lab`
- Network: `10.10.10.0/24`
- Hypervisor: VMware Workstation
- Network adapter: VMnet1 (Host-only)

### What is covered

- Active Directory installation and domain configuration.
- Organizational units, user accounts, and security groups.
- DNS zones and DHCP scopes.
- Windows workstation domain join.
- Group Policy configuration.
- Ubuntu integration with Active Directory using realmd and SSSD.
- PowerShell scripts for AD, DNS, DHCP, and user management.
- Bash scripts for Linux network configuration and domain checks.
- Samba configuration for file sharing.

### Repository Structure

```text
corporate-infrastructure/
├── README.md
├── .gitignore
├── .env.example
├── configs/
│   ├── README.md
│   ├── netplan.yaml.example
│   └── smb.conf.example
├── docs/
│   ├── architecture.md
│   ├── network-topology.md
│   ├── installation-guide.md
│   ├── active-directory-structure.md
│   ├── powershell-automation.md
│   ├── operations-guide.md
│   └── troubleshooting.md
├── linux/
│   ├── README.md
│   ├── configure-network.sh
│   ├── join-domain.sh
│   └── check-domain.sh
└── powershell/
    ├── README.md
    ├── Configure-ADStructure.ps1
    ├── Configure-DNS.ps1
    ├── Configure-DHCP.ps1
    ├── New-ADUsers.ps1
    └── Get-InfrastructureStatus.ps1
```

### Documentation

- [Architecture](docs/architecture.md)
- [Network Topology](docs/network-topology.md)
- [Installation Guide](docs/installation-guide.md)
- [Active Directory Structure](docs/active-directory-structure.md)
- [PowerShell Automation](docs/powershell-automation.md)
- [Operations Guide](docs/operations-guide.md)
- [Troubleshooting](docs/troubleshooting.md)

### Technologies

VMware Workstation, Windows Server 2025, Windows 11, Active Directory, DNS, DHCP, Group Policy, Ubuntu Server 24.04, realmd, SSSD, Samba, PowerShell, Bash, Netplan.

---

## Русский

Лабораторная корпоративная сеть, развернутая в VMware Workstation. В состав входят контроллер домена на Windows Server, рабочая станция Windows и сервер Ubuntu.

Основная задача проекта — настроить Active Directory, сетевые службы, подключение Windows и Linux к домену и автоматизировать типовые задачи администрирования.

### Инфраструктура

| Имя узла | ОС | Назначение | IP-адрес |
|---|---|---|---|
| CORP-DC01 | Windows Server 2025 | Контроллер домена, DNS, DHCP | 10.10.10.10 |
| CORP-WS01 | Windows 11 | Рабочая станция домена | DHCP |
| CORP-LNX01 | Ubuntu Server 24.04 | Linux-сервер в домене | 10.10.10.20 |

- Домен: `corp.lab`
- Сеть: `10.10.10.0/24`
- Гипервизор: VMware Workstation
- Сетевой адаптер: VMnet1 (Host-only)

### Что реализуется

- Установка Active Directory и настройка домена.
- Создание организационных подразделений, учетных записей и групп безопасности.
- Настройка DNS-зон и DHCP-областей.
- Ввод рабочей станции Windows в домен.
- Настройка групповых политик.
- Подключение Ubuntu к Active Directory через realmd и SSSD.
- PowerShell-скрипты для управления AD, DNS, DHCP и пользователями.
- Bash-скрипты для настройки сети Linux и проверки домена.
- Конфигурация Samba для организации общего доступа к файлам.

### Структура репозитория

```text
corporate-infrastructure/
├── README.md
├── .gitignore
├── .env.example
├── configs/
│   ├── README.md
│   ├── netplan.yaml.example
│   └── smb.conf.example
├── docs/
│   ├── architecture.md
│   ├── network-topology.md
│   ├── installation-guide.md
│   ├── active-directory-structure.md
│   ├── powershell-automation.md
│   ├── operations-guide.md
│   └── troubleshooting.md
├── linux/
│   ├── README.md
│   ├── configure-network.sh
│   ├── join-domain.sh
│   └── check-domain.sh
└── powershell/
    ├── README.md
    ├── Configure-ADStructure.ps1
    ├── Configure-DNS.ps1
    ├── Configure-DHCP.ps1
    ├── New-ADUsers.ps1
    └── Get-InfrastructureStatus.ps1
```

### Документация

- [Архитектура](docs/architecture.md)
- [Сетевая топология](docs/network-topology.md)
- [Установка и настройка](docs/installation-guide.md)
- [Структура Active Directory](docs/active-directory-structure.md)
- [Автоматизация PowerShell](docs/powershell-automation.md)
- [Эксплуатация](docs/operations-guide.md)
- [Устранение неисправностей](docs/troubleshooting.md)

### Технологии

VMware Workstation, Windows Server 2025, Windows 11, Active Directory, DNS, DHCP, Group Policy, Ubuntu Server 24.04, realmd, SSSD, Samba, PowerShell, Bash, Netplan.

