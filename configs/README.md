
# Configuration Files

## English

This directory contains configuration files and templates used by the corporate infrastructure lab.

## Configuration Inventory

| File | Description |
|---|---|
| `netplan.yaml.example` | Static network configuration template for Ubuntu Server |
| `smb.conf.example` | Samba configuration template for domain integration |
| `.env.example` | Example environment variables for optional services |

## Network Configuration

The lab uses the following network parameters:

| Parameter | Value |
|---|---|
| Network | `10.10.10.0/24` |
| Domain Controller | `10.10.10.10` |
| Linux Server | `10.10.10.20` |
| DNS Domain | `corp.lab` |
| DHCP Range | `10.10.10.100–10.10.10.200` |

## Security Guidelines

- Never commit passwords, private keys, or authentication tokens.
- Keep production credentials outside the repository.
- Use example configuration files as templates.
- Restrict access to sensitive configuration files.
- Review configuration changes before deployment.

---

# Файлы конфигурации

## Русский

В данной директории находятся конфигурационные файлы и шаблоны, используемые в лабораторной корпоративной инфраструктуре.

## Состав конфигураций

| Файл | Описание |
|---|---|
| `netplan.yaml.example` | Шаблон статической сетевой конфигурации Ubuntu Server |
| `smb.conf.example` | Шаблон конфигурации Samba для интеграции с доменом |
| `.env.example` | Пример переменных окружения для дополнительных служб |

## Сетевая конфигурация

В лаборатории используются следующие сетевые параметры:

| Параметр | Значение |
|---|---|
| Сеть | `10.10.10.0/24` |
| Контроллер домена | `10.10.10.10` |
| Linux-сервер | `10.10.10.20` |
| DNS-домен | `corp.lab` |
| Диапазон DHCP | `10.10.10.100–10.10.10.200` |

## Рекомендации по безопасности

- Не добавляйте пароли, приватные ключи и токены в репозиторий.
- Храните рабочие учетные данные вне репозитория.
- Используйте примеры конфигураций в качестве шаблонов.
- Ограничивайте доступ к конфиденциальным конфигурационным файлам.
- Проверяйте изменения конфигурации перед развертыванием.

