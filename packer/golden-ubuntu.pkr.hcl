packer {
  required_version = ">= 1.14.0"

  required_plugins {
    docker = {
      version = ">= 1.0.8"
      source  = "github.com/hashicorp/docker"
    }
    ansible = {
      version = ">= 1.1.1"
      source  = "github.com/hashicorp/ansible"
    }
  }
}

source "docker" "ubuntu_base" {
  image  = var.base_image
  commit = true
  changes = [
    "USER svc_runner",
    "WORKDIR /home/svc_runner",
    "LABEL maintainer=\"Ian Gaidarji\"",
    "LABEL org.opencontainers.image.description=\"Golden Image Ubuntu Hardened via Packer e Ansible\"",
    "CMD [\"/bin/bash\"]"
  ]
}

build {
  name    = "golden-image-factory"
  sources = ["source.docker.ubuntu_base"]

  provisioner "shell" {
    environment_vars = [
      "DEBIAN_FRONTEND=noninteractive"
    ]
    inline = [
      "apt-get update && apt-get install -y python3 sudo"
    ]
  }
  provisioner "ansible" {
    playbook_file = "../ansible/hardening.yml"
    user          = "root"
    extra_arguments = [
      "--extra-vars", "ansible_host=${build.ID} ansible_connection=docker ansible_remote_tmp=/tmp/.ansible/tmp"
    ]
  }

  post-processor "docker-tag" {
    repository = var.image_name
    tags       = [var.image_tag, "latest"]
  }
}