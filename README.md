# ДЗ-4: Terraform для уровня 6

Создаёт в Yandex Cloud: сеть `hw4-network`, подсеть `hw4-subnet` (`10.10.0.0/24`, зона `ru-central1-a`), группу безопасности `hw4-vm-sg` (вход TCP 22, весь выход) и ВМ `hw4-vm` (Ubuntu 24.04, 2 vCPU, 20%, 2 ГБ, 10 ГБ, прерываемая, с внешним IP).

## Подготовка

Нужны установленные `yc` (после `yc init`) и Terraform, а также SSH-ключ `~/.ssh/id_ed25519.pub`.

Учётные данные (токен действует около 12 часов):

```bash
export YC_TOKEN=$(yc iam create-token)
export YC_CLOUD_ID=$(yc config get cloud-id)
export YC_FOLDER_ID=$(yc config get folder-id)
```

## Команды

```bash
terraform init
terraform plan    -var="ssh_public_key_path=~/.ssh/id_ed25519.pub"
terraform apply   -var="ssh_public_key_path=~/.ssh/id_ed25519.pub"
terraform destroy -var="ssh_public_key_path=~/.ssh/id_ed25519.pub"
```

После `apply` выводятся `subnet_cidr`, `vm_internal_ip`, `vm_external_ip`. Подключение: `ssh ubuntu@<vm_external_ip>`.
