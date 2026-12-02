variable "base_image" {
  type        = string
  default     = "ubuntu:24.04"
  description = "Imagem base oficial do Ubuntu"
}

variable "image_name" {
  type        = string
  default     = "golden-ubuntu-hardened"
  description = "Nome da Golden Image gerada"
}

variable "image_tag" {
  type        = string
  default     = "1.0.0"
  description = "Versão semântica da imagem"
}