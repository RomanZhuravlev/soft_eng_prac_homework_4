# ДЗ-4: облака

**ФИО:** Журавлёв Роман Александрович

**Ожидаемая оценка:** 6 баллов + 1 бонусный балл за Terraform (уровень 6)

**Провайдер:** Yandex Cloud

**Terraform-файлы:** `main.tf`, `level6.tf` (приложены к отчёту, команды запуска в `README.md`)

---

## 4 балла: аккаунт и вход в консоль

Зарегистрирован аккаунт в Yandex Cloud, выполнен вход в консоль управления.

![Консоль Yandex Cloud после входа](screenshots/01_console.png)

---

## 6 баллов: сеть, подсеть и ВМ

Сеть, подсеть, группа безопасности и ВМ созданы через Terraform (`main.tf`, `level6.tf`).

### Параметры

| Параметр | Значение |
| --- | --- |
| Сеть | `hw4-network` |
| Подсеть | `hw4-subnet` |
| Диапазон подсети | `10.10.0.0/24` |
| Группа безопасности | `hw4-vm-sg` (вход: TCP 22 с `0.0.0.0/0`, выход: любой) |
| ВМ | `hw4-vm` (Ubuntu 24.04, 2 vCPU, доля 20%, 2 ГБ RAM, диск 10 ГБ, прерываемая) |
| Внутренний IP ВМ | `10.10.0.34` |
| Внешний IP ВМ | `51.250.64.196` |

### Скриншоты консоли

![Сеть hw4-network](screenshots/02_network.png)

![Подсеть hw4-subnet (CIDR 10.10.0.0/24)](screenshots/03_subnet.png)

![ВМ hw4-vm, часть 1](screenshots/04_1_vm.png)

![ВМ hw4-vm, часть 2](screenshots/04_2_vm.png)

### Подключение по SSH

```text
$ ssh ubuntu@51.250.64.196
...
ubuntu@fhm3fg7apla35co26h23:~$ hostname
fhm3fg7apla35co26h23
ubuntu@fhm3fg7apla35co26h23:~$ ip -brief address
lo               UNKNOWN        127.0.0.1/8 ::1/128
eth0             UP             10.10.0.34/24 metric 100 fe80::d20d:37ff:fec0:eacd/64
```

![SSH-сессия с hostname и ip -brief address](screenshots/05_ssh.png)

### Terraform (бонус +1)

Сеть, подсеть, ВМ и её группа безопасности описаны в `level6.tf`. Результат `terraform apply`:

```text
Apply complete! Resources: 4 added, 0 changed, 0 destroyed.

subnet_cidr    = ["10.10.0.0/24"]
vm_internal_ip = "10.10.0.34"
vm_external_ip = "51.250.64.196"
```

---

## Воспроизведение через Terraform

```bash
export YC_TOKEN=$(yc iam create-token)
export YC_CLOUD_ID=$(yc config get cloud-id)
export YC_FOLDER_ID=$(yc config get folder-id)

terraform init
terraform plan    -var="ssh_public_key_path=~/.ssh/id_ed25519.pub"
terraform apply   -var="ssh_public_key_path=~/.ssh/id_ed25519.pub"
terraform destroy -var="ssh_public_key_path=~/.ssh/id_ed25519.pub"
```

Для `terraform init` в России используется зеркало провайдеров Yandex Cloud, настроенное в `~/.terraformrc`.

После демонстрации все ресурсы удалены командой `terraform destroy`.
