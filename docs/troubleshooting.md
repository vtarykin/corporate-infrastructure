
# Troubleshooting Guide

## English

This document describes common issues encountered while deploying and operating the corporate infrastructure lab.

## 1. Windows Server has an APIPA address

**Symptoms**

- The server receives an address beginning with `169.254`.
- The server cannot communicate with other lab machines.

**Resolution**

1. Confirm that the virtual network adapter is connected to `VMnet1`.
2. Verify that `VMnet1` uses the `10.10.10.0/24` subnet.
3. Configure the domain controller with a static address:

   - IP address: `10.10.10.10`
   - Subnet mask: `255.255.255.0`
   - Preferred DNS: `10.10.10.10`

4. Run:

```powershell
ipconfig /all
```

5. Confirm that the adapter has the expected static configuration.

## 2. Windows client does not receive a DHCP address

**Symptoms**

- The client receives an address beginning with `169.254`.
- The client does not receive an address from the configured DHCP scope.

**Resolution**

On the DHCP server:

```powershell
Get-DhcpServerv4Scope
Get-DhcpServerv4Lease -ScopeId 10.10.10.0
Get-Service DHCPServer
```

Verify that:

- The DHCP scope is active.
- The DHCP server is authorized in Active Directory.
- The DHCP service is running.
- The client is connected to `VMnet1`.
- VMware DHCP is disabled for `VMnet1`.

On the Windows client:

```powershell
ipconfig /release
ipconfig /renew
ipconfig /all
```

## 3. Domain name cannot be resolved

**Symptoms**

- `nslookup corp.lab` fails.
- The client cannot locate the domain controller.
- Domain join fails with a DNS-related error.

**Resolution**

Verify the DNS configuration on the client:

```powershell
ipconfig /all
```

The DNS server must be:

`10.10.10.10`

Test DNS:

```powershell
nslookup corp.lab
nslookup CORP-DC01.corp.lab
```

On the domain controller, verify that the DNS service is running and that the `corp.lab` zone exists.

```powershell
Get-Service DNS
Get-DnsServerZone
```

Do not configure public DNS servers directly on domain clients. Domain clients should use the Active Directory DNS server.

## 4. Windows client cannot join the domain

**Symptoms**

- The domain join operation fails.
- The client cannot find a domain controller.
- The credentials are rejected.

**Resolution**

1. Confirm that the client can reach `10.10.10.10`.
2. Verify that the client uses `10.10.10.10` as its DNS server.
3. Check that the domain controller is running.
4. Verify the domain name:

   `corp.lab`

5. Confirm that the account has permission to join computers to the domain.
6. Check the system time on the client and domain controller.

Run:

```powershell
nltest /dsgetdc:corp.lab
w32tm /query /status
```

## 5. Group Policy is not applied

**Symptoms**

- Expected security settings are missing.
- The user or computer does not receive the configured policy.

**Resolution**

Run on the Windows client:

```powershell
gpupdate /force
gpresult /r
gpresult /h C:\gpresult.html
```

Verify that:

- The user or computer is located in the correct organizational unit.
- The GPO is linked to the appropriate OU.
- The GPO is enabled.
- Security filtering allows the user or computer to apply the policy.
- The client can communicate with the domain controller.

## 6. Linux server cannot resolve domain names

**Symptoms**

- `getent hosts corp-dc01.corp.lab` returns no result.
- Domain join or authentication fails.

**Resolution**

Check the network configuration:

```bash
ip address
ip route
resolvectl status
```

Verify that the DNS server is `10.10.10.10`.

Test DNS and connectivity:

```bash
getent hosts corp-dc01.corp.lab
ping -c 4 10.10.10.10
```

If the DNS configuration is incorrect, update the Ubuntu network configuration and restart or reapply networking.

## 7. Linux domain authentication fails

**Symptoms**

- The Linux server is not listed as a domain member.
- Domain users cannot authenticate.
- Kerberos authentication fails.

**Resolution**

Check domain membership:

```bash
realm list
```

Check Kerberos configuration and time synchronization:

```bash
timedatectl
klist
```

Verify that:

- The Linux server uses the Active Directory DNS server.
- The hostname and DNS records are correct.
- The system time is synchronized with the domain controller.
- Required domain services are reachable.
- The domain join operation completed successfully.

## 8. SSH connection to Windows Server fails

**Symptoms**

- SSH connection is refused or times out.
- The host cannot connect to `10.10.10.10`.

**Resolution**

On Windows Server, verify that OpenSSH Server is installed and running:

```powershell
Get-Service sshd
```

Start the service if necessary:

```powershell
Start-Service sshd
Set-Service sshd -StartupType Automatic
```

Verify the firewall rule:

```powershell
Get-NetFirewallRule -Name *OpenSSH*
```

From the host computer, connect using:

```bash
ssh Administrator@10.10.10.10
```

Confirm that the host has connectivity to the VMware Host-only network.

---

# Руководство по устранению неполадок

## Русский

В документе описаны распространенные проблемы при развертывании и эксплуатации лабораторной корпоративной инфраструктуры.

## 1. Windows Server получил APIPA-адрес

**Симптомы**

- Сервер получил адрес, начинающийся с `169.254`.
- Сервер не может взаимодействовать с другими виртуальными машинами лаборатории.

**Решение**

1. Убедитесь, что сетевой адаптер виртуальной машины подключен к `VMnet1`.
2. Проверьте, что подсеть `VMnet1` — `10.10.10.0/24`.
3. Настройте контроллер домена со статическим адресом:

   - IP-адрес: `10.10.10.10`
   - Маска подсети: `255.255.255.0`
   - Предпочитаемый DNS: `10.10.10.10`

4. Выполните:

```powershell
ipconfig /all
```

5. Убедитесь, что адаптер использует ожидаемые статические параметры.

## 2. Windows-клиент не получает DHCP-адрес

**Симптомы**

- Клиент получает адрес, начинающийся с `169.254`.
- Клиент не получает адрес из настроенной DHCP-области.

**Решение**

На DHCP-сервере:

```powershell
Get-DhcpServerv4Scope
Get-DhcpServerv4Lease -ScopeId 10.10.10.0
Get-Service DHCPServer
```

Проверьте, что:

- DHCP-область активна.
- DHCP-сервер авторизован в Active Directory.
- Служба DHCP запущена.
- Клиент подключен к `VMnet1`.
- DHCP VMware отключен для `VMnet1`.

На Windows-клиенте:

```powershell
ipconfig /release
ipconfig /renew
ipconfig /all
```

## 3. Не удается разрешить доменное имя

**Симптомы**

- `nslookup corp.lab` завершается ошибкой.
- Клиент не может обнаружить контроллер домена.
- Включение в домен завершается ошибкой DNS.

**Решение**

Проверьте DNS-конфигурацию клиента:

```powershell
ipconfig /all
```

DNS-сервер должен быть:

`10.10.10.10`

Проверьте DNS:

```powershell
nslookup corp.lab
nslookup CORP-DC01.corp.lab
```

На контроллере домена убедитесь, что служба DNS запущена и зона `corp.lab` существует.

```powershell
Get-Service DNS
Get-DnsServerZone
```

Не указывайте публичные DNS-серверы непосредственно на доменных клиентах. Клиенты домена должны использовать DNS-сервер Active Directory.

## 4. Windows-клиент не удается включить в домен

**Симптомы**

- Операция включения в домен завершается ошибкой.
- Клиент не может найти контроллер домена.
- Учетные данные отклоняются.

**Решение**

1. Убедитесь, что клиент может подключиться к `10.10.10.10`.
2. Проверьте, что DNS-сервер клиента — `10.10.10.10`.
3. Убедитесь, что контроллер домена запущен.
4. Проверьте имя домена:

   `corp.lab`

5. Убедитесь, что учетная запись имеет право включать компьютеры в домен.
6. Проверьте системное время клиента и контроллера домена.

Выполните:

```powershell
nltest /dsgetdc:corp.lab
w32tm /query /status
```

## 5. Group Policy не применяется

**Симптомы**

- Ожидаемые параметры безопасности отсутствуют.
- Пользователь или компьютер не получает настроенную политику.

**Решение**

На Windows-клиенте выполните:

```powershell
gpupdate /force
gpresult /r
gpresult /h C:\gpresult.html
```

Проверьте, что:

- Пользователь или компьютер находится в правильном организационном подразделении.
- GPO связана с соответствующим OU.
- GPO включена.
- Фильтрация безопасности разрешает применение политики.
- Клиент может взаимодействовать с контроллером домена.

## 6. Linux-сервер не разрешает доменные имена

**Симптомы**

- `getent hosts corp-dc01.corp.lab` не возвращает результат.
- Включение Linux в домен или аутентификация завершается ошибкой.

**Решение**

Проверьте сетевую конфигурацию:

```bash
ip address
ip route
resolvectl status
```

Убедитесь, что DNS-сервер — `10.10.10.10`.

Проверьте DNS и сетевую доступность:

```bash
getent hosts corp-dc01.corp.lab
ping -c 4 10.10.10.10
```

Если DNS настроен неправильно, исправьте конфигурацию сети Ubuntu и повторно примените сетевые настройки.

## 7. Не работает доменная аутентификация Linux

**Симптомы**

- Linux-сервер не отображается как участник домена.
- Доменные пользователи не могут пройти аутентификацию.
- Возникают ошибки Kerberos.

**Решение**

Проверьте членство в домене:

```bash
realm list
```

Проверьте конфигурацию Kerberos и синхронизацию времени:

```bash
timedatectl
klist
```

Убедитесь, что:

- Linux-сервер использует DNS-сервер Active Directory.
- Имя узла и DNS-записи настроены правильно.
- Системное время синхронизировано с контроллером домена.
- Необходимые доменные службы доступны.
- Операция включения в домен завершилась успешно.

## 8. Не удается подключиться к Windows Server по SSH

**Симптомы**

- SSH-соединение отклоняется или завершается по тайм-ауту.
- Хост не может подключиться к `10.10.10.10`.

**Решение**

На Windows Server проверьте, установлен ли OpenSSH Server и запущена ли служба:

```powershell
Get-Service sshd
```

При необходимости запустите службу:

```powershell
Start-Service sshd
Set-Service sshd -StartupType Automatic
```

Проверьте правило брандмауэра:

```powershell
Get-NetFirewallRule -Name *OpenSSH*
```

С хост-компьютера выполните:

```bash
ssh Administrator@10.10.10.10
```

Убедитесь, что хост имеет сетевую доступность VMware Host-only сети.

