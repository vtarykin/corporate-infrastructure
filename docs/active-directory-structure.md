
# Active Directory Structure

## English

This document describes the organizational structure, security groups, and user accounts configured in the `corp.lab` Active Directory domain.

## Organizational Units

The following OU structure separates users, workstations, servers, and administrative accounts.

```text
corp.lab
├── OU=Corporate
│   ├── OU=Users
│   ├── OU=Groups
│   └── OU=Workstations
├── OU=Servers
└── OU=Admins
```

| Organizational Unit | Purpose |
|---|---|
| `Corporate` | Corporate directory objects |
| `Users` | Standard employee accounts |
| `Groups` | Security groups |
| `Workstations` | Domain-joined client computers |
| `Servers` | Server computer accounts |
| `Admins` | Administrative accounts |

## Security Groups

| Group | Purpose |
|---|---|
| `GG-IT-Admins` | IT administration |
| `GG-Employees` | Standard employee access |
| `GG-FileShare-Read` | Read access to shared files |
| `GG-FileShare-Modify` | Modify access to shared files |

Use security groups to assign permissions instead of granting access directly to individual users.

## User Accounts

Create separate accounts for standard daily work and administrative tasks.

Example account naming convention:

```text
firstname.lastname
adm.firstname.lastname
```

Administrative accounts should not be used for routine workstation activities.

## Group Policy

Recommended Group Policy configuration:

- Password and account lockout policies
- Windows Defender Firewall configuration
- Workstation security settings
- Restriction of local administrator access
- User environment configuration

Link policies to the appropriate organizational units and verify their application using `gpresult`.

---

# Структура Active Directory

## Русский

В документе описана структура организационных подразделений, групп безопасности и учетных записей домена Active Directory `corp.lab`.

## Организационные подразделения

Следующая структура OU разделяет пользователей, рабочие станции, серверы и административные учетные записи.

```text
corp.lab
├── OU=Corporate
│   ├── OU=Users
│   ├── OU=Groups
│   └── OU=Workstations
├── OU=Servers
└── OU=Admins
```

| Организационное подразделение | Назначение |
|---|---|
| `Corporate` | Корпоративные объекты каталога |
| `Users` | Стандартные учетные записи сотрудников |
| `Groups` | Группы безопасности |
| `Workstations` | Доменные рабочие станции |
| `Servers` | Учетные записи серверов |
| `Admins` | Административные учетные записи |

## Группы безопасности

| Группа | Назначение |
|---|---|
| `GG-IT-Admins` | Администрирование IT-инфраструктуры |
| `GG-Employees` | Стандартный доступ сотрудников |
| `GG-FileShare-Read` | Чтение общих файлов |
| `GG-FileShare-Modify` | Изменение общих файлов |

Для назначения разрешений используйте группы безопасности, а не предоставляйте доступ отдельным пользователям напрямую.

## Учетные записи пользователей

Создавайте отдельные учетные записи для повседневной работы и административных задач.

Пример соглашения об именовании:

```text
firstname.lastname
adm.firstname.lastname
```

Административные учетные записи не следует использовать для обычной работы на рабочих станциях.

## Групповые политики

Рекомендуемые настройки Group Policy:

- Политики паролей и блокировки учетных записей
- Настройка Windows Defender Firewall
- Параметры безопасности рабочих станций
- Ограничение локальных административных прав
- Настройка пользовательского окружения

Связывайте политики с соответствующими организационными подразделениями и проверяйте их применение с помощью `gpresult`.

