
# Infrastructure Architecture

## Overview

The corporate infrastructure is built around a centralized Active Directory domain with integrated Windows and Linux systems.

The environment provides centralized identity management, network services, workstation administration, and shared storage access.

## Infrastructure Components

| Host | Operating System | Role | IP Address |
|---|---|---|---|
| CORP-DC01 | Windows Server 2025 | Domain Controller, DNS, DHCP | 10.10.10.10 |
| CORP-WS01 | Windows 11 | Domain Workstation | DHCP |
| CORP-LNX01 | Ubuntu Server 24.04 | Linux Domain Member, SMB Client | 10.10.10.20 |

## Domain Configuration

| Parameter | Value |
|---|---|
| Domain Name | `corp.lab` |
| NetBIOS Name | `CORP` |
| Domain Controller | `CORP-DC01` |
| Domain Controller FQDN | `corp-dc01.corp.lab` |
| DNS Server | `10.10.10.10` |
| Network | `10.10.10.0/24` |

## Network Design

The laboratory uses an isolated VMware Host-only network to prevent interference with the host's physical network.

The domain controller provides DNS and DHCP services to domain clients.

The Linux server uses a statically assigned IP address and the domain controller as its DNS resolver.

## Active Directory Structure

The domain contains the following organizational units:

- `OU=Users`
- `OU=Groups`
- `OU=Workstations`
- `OU=Servers`

User accounts and security groups are organized according to administrative roles.

Group Policy Objects are linked to appropriate organizational units to enforce workstation and user configuration.

## Authentication and Access

Windows domain clients authenticate using Active Directory.

The Ubuntu server is integrated with the domain using Kerberos and SSSD.

SMB resources are accessed using domain credentials and group-based permissions.

## Security Considerations

- Administrative accounts are separated from standard user accounts.
- Access to shared resources is controlled through security groups.
- Group Policy is used to enforce workstation security settings.
- Domain services are restricted to the laboratory network.
- Credentials and sensitive configuration data are not stored in the repository.

## Архитектура инфраструктуры

## Обзор

Корпоративная инфраструктура построена на базе централизованного домена Active Directory с интеграцией Windows- и Linux-систем.

Инфраструктура обеспечивает централизованное управление идентификацией пользователей, сетевыми службами, рабочими станциями и доступом к общим ресурсам.

## Компоненты инфраструктуры

| Узел | Операционная система | Роль | IP-адрес |
|---|---|---|---|
| CORP-DC01 | Windows Server 2025 | Контроллер домена, DNS, DHCP | 10.10.10.10 |
| CORP-WS01 | Windows 11 | Доменная рабочая станция | DHCP |
| CORP-LNX01 | Ubuntu Server 24.04 | Linux-сервер в домене, SMB-клиент | 10.10.10.20 |

## Конфигурация домена

| Параметр | Значение |
|---|---|
| Имя домена | `corp.lab` |
| NetBIOS-имя | `CORP` |
| Контроллер домена | `CORP-DC01` |
| FQDN контроллера домена | `corp-dc01.corp.lab` |
| DNS-сервер | `10.10.10.10` |
| Сеть | `10.10.10.0/24` |

## Сетевая архитектура

Лаборатория использует изолированную сеть VMware Host-only, которая исключает влияние лабораторной инфраструктуры на физическую сеть хоста.

Контроллер домена предоставляет клиентам службы DNS и DHCP.

Linux-сервер использует статический IP-адрес и контроллер домена в качестве DNS-сервера.

## Структура Active Directory

В домене созданы следующие организационные подразделения:

- `OU=Users`
- `OU=Groups`
- `OU=Workstations`
- `OU=Servers`

Учетные записи пользователей и группы безопасности организованы в соответствии с административными ролями.

Групповые политики GPO связаны с соответствующими организационными подразделениями для централизованной настройки пользователей и рабочих станций.

## Аутентификация и доступ

Windows-клиенты используют Active Directory для доменной аутентификации.

Ubuntu Server интегрирован с доменом с использованием Kerberos и SSSD.

Доступ к SMB-ресурсам осуществляется с использованием доменных учетных записей и разрешений на основе групп безопасности.

## Безопасность

- Административные учетные записи отделены от обычных пользовательских учетных записей.
- Доступ к общим ресурсам контролируется группами безопасности.
- Групповые политики используются для применения настроек безопасности рабочих станций.
- Доменные службы ограничены лабораторной сетью.
- Учетные данные и конфиденциальные параметры не хранятся в репозитории.

