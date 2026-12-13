variable "ssh_public_key_path" {
  default = "~/.ssh/id_ed25519.pub"
}

resource "yandex_vpc_network" "net" {
  name = "hw4-network"
}

resource "yandex_vpc_subnet" "subnet" {
  name           = "hw4-subnet"
  zone           = "ru-central1-a"
  network_id     = yandex_vpc_network.net.id
  v4_cidr_blocks = ["10.10.0.0/24"]
}

resource "yandex_vpc_security_group" "vm_sg" {
  name       = "hw4-vm-sg"
  network_id = yandex_vpc_network.net.id

  ingress {
    protocol       = "TCP"
    port           = 22
    v4_cidr_blocks = ["0.0.0.0/0"]
  }

  egress {
    protocol       = "ANY"
    v4_cidr_blocks = ["0.0.0.0/0"]
  }
}

data "yandex_compute_image" "ubuntu" {
  family = "ubuntu-2404-lts"
}

resource "yandex_compute_instance" "vm" {
  name        = "hw4-vm"
  platform_id = "standard-v2"

  resources {
    cores         = 2
    memory        = 2
    core_fraction = 20
  }

  scheduling_policy {
    preemptible = true
  }

  boot_disk {
    initialize_params {
      image_id = data.yandex_compute_image.ubuntu.id
      size     = 10
    }
  }

  network_interface {
    subnet_id          = yandex_vpc_subnet.subnet.id
    nat                = true
    security_group_ids = [yandex_vpc_security_group.vm_sg.id]
  }

  metadata = {
    ssh-keys = "ubuntu:${file(pathexpand(var.ssh_public_key_path))}"
  }
}

output "subnet_cidr" {
  value = yandex_vpc_subnet.subnet.v4_cidr_blocks
}
output "vm_internal_ip" {
  value = yandex_compute_instance.vm.network_interface[0].ip_address
}
output "vm_external_ip" {
  value = yandex_compute_instance.vm.network_interface[0].nat_ip_address
}
