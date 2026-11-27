
# Linux Administration Scripts

## English

This directory contains Bash scripts for configuring and validating the Ubuntu Server domain integration.

### Scripts

| Script | Purpose |
|---|---|
| `configure-network.sh` | Configures the static IP address, DNS, and hostname |
| `join-domain.sh` | Discovers and joins the Active Directory domain using realmd and SSSD |
| `check-domain.sh` | Validates network connectivity and domain integration |

### Environment

| Parameter | Value |
|---|---|
| Operating system | Ubuntu Server 24.04 LTS |
| Hostname | `CORP-LNX01` |
| Domain | `corp.lab` |
| Static IP | `10.10.10.20/24` |
| DNS server | `10.10.10.10` |

### Execution

Make the scripts executable:

```bash
chmod +x linux/*.sh
```

Configure the network, replacing `ens33` with the actual network interface name:

```bash
sudo ./linux/configure-network.sh ens33
```

After network configuration and connectivity verification, join the domain:

```bash
sudo ./linux/join-domain.sh
```

Validate the configuration:

```bash
sudo ./linux/check-domain.sh
```

### Requirements

- Ubuntu Server 24.04 LTS
- Working network connectivity to the domain controller
- Correct DNS configuration
- Active Directory domain credentials
- Sudo privileges

## Русский

В этом каталоге находятся Bash-скрипты для настройки и проверки интеграции Ubuntu Server с доменом Active Directory.

### Скрипты

| Скрипт | Назначение |
|---|---|
| `configure-network.sh` | Настройка статического IP-адреса, DNS и имени узла |
| `join-domain.sh` | Обнаружение и подключение к домену Active Directory с помощью realmd и SSSD |
| `check-domain.sh` | Проверка сетевого соединения и интеграции с доменом |

### Окружение

| Параметр | Значение |
|---|---|
| Операционная система | Ubuntu Server 24.04 LTS |
| Имя узла | `CORP-LNX01` |
| Домен | `corp.lab` |
| Статический IP | `10.10.10.20/24` |
| DNS-сервер | `10.10.10.10` |

### Запуск

Сделайте скрипты исполняемыми:

```bash
chmod +x linux/*.sh
```

Настройте сеть, заменив `ens33` на фактическое имя сетевого интерфейса:

```bash
sudo ./linux/configure-network.sh ens33
```

После настройки сети и проверки соединения подключите сервер к домену:

```bash
sudo ./linux/join-domain.sh
```

Проверьте конфигурацию:

```bash
sudo ./linux/check-domain.sh
```

### Требования

- Ubuntu Server 24.04 LTS
- Рабочее сетевое соединение с контроллером домена
- Корректная настройка DNS
- Учетные данные Active Directory
- Права sudo

