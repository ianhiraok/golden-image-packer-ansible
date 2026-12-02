# 🏭 Golden Image Factory (Packer + Ansible + GitHub Actions)

Pipeline automatizada de **Infraestrutura Imutável** para criação, endurecimento (*hardening*) e publicação contínua de imagens base padronizadas (*Golden Images*), eliminando configurações manuais em servidores e containers.

[![Build Golden Image](https://github.com/ianhiraok/golden-image-packer-ansible/actions/workflows/build-image.yml/badge.svg?branch=main)](https://github.com/ianhiraok/golden-image-packer-ansible/actions/workflows/build-image.yml)

---

## 🎯 Problema Resolvido & Arquitetura

Em ambientes corporativos e de nuvem, configurar servidores manualmente gera *configuration drift* (ambientes divergentes entre homologação e produção) e falhas de segurança. Este projeto aplica o conceito de **Infraestrutura Imutável**: toda alteração de pacote, usuário ou política de segurança é versionada em código e gera uma nova imagem pronta para uso.

```mermaid
flowchart LR
    A[Git Push / PR] --> B[GitHub Actions]
    B --> C[Packer Init & Validate]
    C --> D[Packer Build: Ubuntu 24.04]
    D --> E[Ansible Provisioner: Hardening]
    E --> F[Docker Tag Versionada]
    F --> G[(GitHub Container Registry)]
