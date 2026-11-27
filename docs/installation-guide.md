
# Installation Guide

## English

This guide describes how to deploy the corporate infrastructure lab in VMware Workstation.

## 1. Lab prerequisites

Required software and virtual machines:

- VMware Workstation
- Windows Server 2025
- Windows 10/11 Pro, Enterprise, or Education client
- Ubuntu Server 24.04 LTS
- Administrative access to the host computer

Recommended VM resources:

| Virtual machine | CPU | RAM | Disk |
|---|---:|---:|---:|
| CORP-DC01 | 2 vCPU | 4 GB | 60 GB |
| CORP-WS01 | 2 vCPU | 4 GB | 60 GB |
| CORP-LNX01 | 2 vCPU | 2 GB | 25 GB |

## 2. Configure the VMware network

1. Open VMware Virtual Network Editor with administrator privileges.
2. Select `VMnet1`.
3. Set the network type to **Host-only**.
4. Configure the subnet as `10.10.10.0/24`.
5. Disable VMware DHCP for `VMnet1`.
6. Apply the configuration.

All lab virtual machines must use the `VMnet1` network adapter.

## 3. Configure the domain controller

Create a Windows Server 2025 virtual machine with the following settings:

| Setting | Value |
|---|---|
| Computer name | `CORP-DC01` |
| Network adapter | `VMnet1` |
| IPv4 address | `10.10.10.10` |
| Subnet mask | `255.255.255.0` |
| Preferred DNS | `10.10.10.10` |

Rename the server and restart it.

Install the Active Directory Domain Services role and promote the server to a domain controller for the new forest:

`corp.lab`

After promotion, restart the server and verify that the domain controller and DNS services are running.

## 4. Configure DNS and DHCP

Configure the DNS zone `corp.lab`.

Create or verify the following DNS records:

| Record | Address |
|---|---|
| `CORP-DC01.corp.lab` | `10.10.10.10` |
| `CORP-LNX01.corp.lab` | `10.10.10.20` |

Install the DHCP Server role and configure the scope:

| Setting | Value |
|---|---|
| Scope name | `CORP-LAN` |
| Start address | `10.10.10.100` |
| End address | `10.10.10.200` |
| Subnet mask | `255.255.255.0` |
| DNS server | `10.10.10.10` |
| DNS domain | `corp.lab` |

Authorize the DHCP server in Active Directory and activate the scope.

The lab network is isolated, so a default gateway is not required unless routing is configured separately.

## 5. Configure Active Directory

Create the organizational units, security groups, and user accounts according to the project structure.

Apply the required Group Policy Objects, including:

- Password and account policies
- Workstation security settings
- Windows Defender Firewall settings
- Administrative access restrictions

Verify that the policies are linked to the appropriate organizational units.

## 6. Configure the Windows client

Create the `CORP-WS01` virtual machine.

1. Connect its network adapter to `VMnet1`.
2. Configure IPv4 and DNS to obtain settings automatically.
3. Confirm that the client receives an address from the DHCP scope.
4. Set the DNS server to `10.10.10.10`.
5. Join the computer to the `corp.lab` domain.
6. Restart the client.
7. Sign in using a domain account.

Windows Home editions do not support joining an Active Directory domain.

## 7. Configure the Linux server

Install Ubuntu Server 24.04 LTS and configure:

| Setting | Value |
|---|---|
| Hostname | `CORP-LNX01` |
| IPv4 address | `10.10.10.20/24` |
| DNS server | `10.10.10.10` |
| DNS search domain | `corp.lab` |

Verify connectivity to the domain controller and DNS resolution.

Configure the Linux server as a domain member using the appropriate Samba, Kerberos, and realmd components. Verify domain authentication and access to the required shared resources.

## 8. Validate the infrastructure

Run the following checks from the Windows client:

```powershell
ipconfig /all
nslookup corp.lab
nslookup CORP-DC01.corp.lab
nltest /dsgetdc:corp.lab
gpresult /r
```

Run the following checks from Ubuntu:

```bash
ip address
resolvectl status
ping -c 4 10.10.10.10
getent hosts corp-dc01.corp.lab
realm list
```

Confirm that:

- The Windows client receives a DHCP lease.
- DNS resolves the domain controller and Linux server.
- The Windows client can locate the domain controller.
- Group Policy is applied.
- Linux resolves domain names and authenticates against the domain.

---

# Руководство по установке

## Русский

Данное руководство описывает развертывание лабораторной корпоративной инфраструктуры в VMware Workstation.

## 1. Требования

Необходимое программное обеспечение и виртуальные машины:

- VMware Workstation
- Windows Server 2025
- Windows 10/11 Pro, Enterprise или Education
- Ubuntu Server 24.04 LTS
- Административный доступ к хост-компьютеру

Рекомендуемые ресурсы виртуальных машин:

| Виртуальная машина | CPU | RAM | Диск |
|---|---:|---:|---:|
| CORP-DC01 | 2 vCPU | 4 GB | 60 GB |
| CORP-WS01 | 2 vCPU | 4 GB | 60 GB |
| CORP-LNX01 | 2 vCPU | 2 GB | 25 GB |

## 2. Настройка сети VMware

1. Откройте Virtual Network Editor VMware с правами администратора.
2. Выберите `VMnet1`.
3. Установите тип сети **Host-only**.
4. Укажите подсеть `10.10.10.0/24`.
5. Отключите DHCP VMware для `VMnet1`.
6. Примените настройки.

Все виртуальные машины лаборатории должны использовать сетевой адаптер `VMnet1`.

## 3. Настройка контроллера домена

Создайте виртуальную машину Windows Server 2025 со следующими параметрами:

| Параметр | Значение |
|---|---|
| Имя компьютера | `CORP-DC01` |
| Сетевой адаптер | `VMnet1` |
OAOAOA| IPv4-адрес | `10.10.10.10` |
| Маска подсети | `255.255.255.0` |
OAOAOA| Предпочитаемый DNS | `10.10.10.10` |

OAOAOAПереименуйте сервер и перезагрузите его.

OAOAOAУстановите роль Active Directory Domain Services и выполните повышение сервера до контроллера домена нового леса:

`corp.lab`

После повышения перезагрузите сервер и проверьте работу служб контроллера домена и DNS.

## 4. Настройка DNS и DHCP

Настройте DNS-зону `corp.lab`.

Создайте или проверьте следующие DNS-записи:

| Запись | Адрес |
|---|---|
| `CORP-DC01.corp.lab` | `10.10.10.10` |
| `CORP-LNX01.corp.lab` | `10.10.10.20` |

Установите роль DHCP Server и настройте область:

| Параметр | Значение |
|---|---|
| Имя области | `CORP-LAN` |
| Начальный адрес | `10.10.10.100` |
| Конечный адрес | `10.10.10.200` |
| Маска подсети | `255.255.255.0` |
| DNS-сервер | `10.10.10.10` |
| DNS-домен | `corp.lab` |

Авторизуйте DHCP-сервер в Active Directory и активируйте область.

Сеть лаборатории изолирована, поэтому шлюз по умолчанию не требуется, если маршрутизация не настроена отдельно.

## 5. Настройка Active Directory

Создайте организационные подразделения, группы безопасности и учетные записи пользователей согласно структуре проекта.

Примените необходимые объекты групповой политики, включая:

- Политики паролей и учетных записей
- Параметры безопасности рабочих станций
- Настройки Windows Defender Firewall
- Ограничения административного доступа

Проверьте, что политики связаны с соответствующими организационными подразделениями.

## 6. Настройка Windows-клиента

Создайте виртуальную машину `CORP-WS01`.

1. Подключите сетевой адаптер к `VMnet1`.
2. Настройте автоматическое получение IPv4 и DNS.
3. Убедитесь, что клиент получил адрес из DHCP-области.
4. Проверьте, что DNS-сервером является `10.10.10.10`.
5. Включите компьютер в домен `corp.lab`.
6. Перезагрузите клиент.
7. Выполните вход с доменной учетной записью.

Редакции Windows Home не поддерживают включение компьютера в домен Active Directory.

## 7. Настройка Linux-сервера

Установите Ubuntu Server 24.04 LTS и настройте:

| Параметр | Значение |
|---|---|
| Имя узла | `CORP-LNX01` |
| IPv4-адрес | `10.10.10.20/24` |
| DNS-сервер | `10.10.10.10` |
| DNS search domain | `corp.lab` |

Проверьте сетевую доступность контроллера домена и разрешение DNS-имен.

Настройте Linux-сервер как участника домена с использованием необходимых компонентов Samba, Kerberos и realmd. Проверьте доменную аутентификацию и доступ к требуемым общим ресурсам.

## 8. Проверка инфраструктуры

Выполните следующие команды на Windows-клиенте:

```powershell
ipconfig /all
nslookup corp.lab
nslookup CORP-DC01.corp.lab
nltest /dsgetdc:corp.lab
gpresult /r
```

Выполните следующие команды на Ubuntu:

```bash
ip address
resolvectl status
ping -c 4 10.10.10.10
getent hosts corp-dc01.corp.lab
realm list
```

Убедитесь, что:

- Windows-клиент получает DHCP-адрес.
- DNS разрешает имена контроллера домена и Linux-сервера.
- Windows-клиент обнаруживает контроллер домена.
- Групповые политики применяются.
- Linux разрешает доменные имена и выполняет аутентификацию в домене.
