
# Network Topology

## Overview

The laboratory network is designed to simulate a small corporate environment with centralized domain services and isolated network connectivity.

The infrastructure runs on VMware Workstation using a Host-only virtual network.

## Network Configuration

| Parameter | Value |
|---|---|
| Network | `10.10.10.0/24` |
| Network Adapter | VMware VMnet1 |
| Network Type | Host-only |
| Domain Controller | `10.10.10.10` |
| Linux Server | `10.10.10.20` |
| DHCP Scope | `10.10.10.100 - 10.10.10.200` |
| DNS Server | `10.10.10.10` |

## Network Diagram

```text
                    Host Machine
                         |
                  VMware VMnet1
                  10.10.10.0/24
                         |
        +----------------+----------------+
        |                |                |
   CORP-DC01        CORP-WS01        CORP-LNX01
 Windows Server      Windows 11       Ubuntu Server
   10.10.10.10         DHCP            10.10.10.20
        |
   AD DS / DNS
      DHCP
```

## IP Address Allocation

| Device | IP Configuration |
|---|---|
| CORP-DC01 | Static: `10.10.10.10/24` |
| CORP-WS01 | DHCP |
| CORP-LNX01 | Static: `10.10.10.20/24` |

The domain controller uses a static IP address to ensure stable DNS and Active Directory operation.

The Windows workstation receives its network configuration dynamically from the DHCP service.

The Linux server uses a static IP address for reliable domain integration and service access.

## DNS Configuration

The domain controller hosts the DNS zone:

`corp.lab`

The following records are configured:

- `corp-dc01.corp.lab` — `10.10.10.10`
- `corp-lnx01.corp.lab` — `10.10.10.20`

Active Directory DNS records provide service discovery for domain clients.

## DHCP Configuration

The DHCP scope distributes network configuration to domain workstations.

| Option | Value |
|---|---|
| Scope | `10.10.10.100 - 10.10.10.200` |
| Subnet Mask | `255.255.255.0` |
| DNS Server | `10.10.10.10` |
| DNS Domain | `corp.lab` |

The DHCP scope excludes statically assigned infrastructure addresses.

## Connectivity Validation

The following checks are used to verify network connectivity:

```powershell
ipconfig /all
ping 10.10.10.10
nslookup corp-dc01.corp.lab
nslookup corp.lab
```

Domain clients must be able to resolve the domain controller and access the required Active Directory services.

## Сетевая топология

## Обзор

Лабораторная сеть предназначена для моделирования небольшой корпоративной инфраструктуры с централизованными доменными службами и изолированным сетевым подключением.

Инфраструктура развёрнута в VMware Workstation с использованием виртуальной сети Host-only.

## Конфигурация сети

| Параметр | Значение |
|---|---|
| Сеть | `10.10.10.0/24` |
| Сетевой адаптер | VMware VMnet1 |
| Тип сети | Host-only |
| Контроллер домена | `10.10.10.10` |
| Linux-сервер | `10.10.10.20` |
| DHCP-диапазон | `10.10.10.100 - 10.10.10.200` |
| DNS-сервер | `10.10.10.10` |

## Схема сети

```text
                    Хостовая машина
                           |
                    VMware VMnet1
                    10.10.10.0/24
                           |
        +------------------+------------------+
        |                  |                  |
   CORP-DC01          CORP-WS01          CORP-LNX01
 Windows Server        Windows 11        Ubuntu Server
   10.10.10.10            DHCP             10.10.10.20
        |
   AD DS / DNS
      DHCP
```

## Распределение IP-адресов

| Устройство | Конфигурация IP |
|---|---|
| CORP-DC01 | Статический: `10.10.10.10/24` |
| CORP-WS01 | DHCP |
| CORP-LNX01 | Статический: `10.10.10.20/24` |

Контроллер домена использует статический IP-адрес для обеспечения стабильной работы DNS и Active Directory.

Windows-клиент получает сетевые параметры динамически от DHCP-службы.

Linux-сервер использует статический IP-адрес для надёжной интеграции с доменом и доступа к инфраструктурным службам.

## Конфигурация DNS

На контроллере домена размещена DNS-зона:

`corp.lab`

Настроены следующие записи:

- `corp-dc01.corp.lab` — `10.10.10.10`
- `corp-lnx01.corp.lab` — `10.10.10.20`

DNS-записи Active Directory обеспечивают обнаружение доменных служб клиентами.

## Конфигурация DHCP

DHCP-область распределяет сетевые параметры между доменными рабочими станциями.

| Параметр | Значение |
|---|---|
| Диапазон | `10.10.10.100 - 10.10.10.200` |
| Маска подсети | `255.255.255.0` |
| DNS-сервер | `10.10.10.10` |
| DNS-домен | `corp.lab` |

Из DHCP-диапазона исключены статические адреса инфраструктурных серверов.

## Проверка сетевого подключения

Для проверки сетевой связности используются следующие команды:

```powershell
ipconfig /all
ping 10.10.10.10
nslookup corp-dc01.corp.lab
nslookup corp.lab
```

Доменные клиенты должны иметь возможность разрешать имя контроллера домена и обращаться к необходимым службам Active Directory.

