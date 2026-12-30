# Entradas do módulo: o main.tf da raiz passa o sufixo, os IDs das VPCs e os IPs de agora dos ambientes do CloudShell
# Os IPs de agora dos dois ambientes do CloudShell (mudam quando a aba cai e volta). Ficam vazios (null) até a parte B
variable "ip_app" {
  type        = string
  description = "IP privado do ambiente vpc-lab-cs-app."
  default     = null

  # Vazio passa; preenchido, para no plan se ainda for o marcador da página ou não for da VPC certa
  validation {
    condition     = var.ip_app == null || can(regex("^10\\.10\\.[0-9]{1,3}\\.[0-9]{1,3}$", var.ip_app))
    error_message = "Use o IP de agora do ambiente vpc-lab-cs-app (começa com 10.10.): preencha o quadro de IPs da página ou troque no terraform.tfvars."
  }
}

variable "ip_dados" {
  type        = string
  description = "IP privado do ambiente vpc-lab-cs-dados."
  default     = null

  # Vazio passa; preenchido, para no plan se ainda for o marcador da página ou não for da VPC certa
  validation {
    condition     = var.ip_dados == null || can(regex("^10\\.20\\.[0-9]{1,3}\\.[0-9]{1,3}$", var.ip_dados))
    error_message = "Use o IP de agora do ambiente vpc-lab-cs-dados (começa com 10.20.): preencha o quadro de IPs da página ou troque no terraform.tfvars."
  }
}

variable "sufixo" {
  type        = string
  description = "O que vai no fim do nome de todo recurso (-terraform), para não se confundir com o caminho pelo console."
}

variable "vpc_app_id" {
  type        = string
  description = "ID da vpc-lab-vpc-app (saída vpc_app_id do módulo base)."
}

variable "vpc_dados_id" {
  type        = string
  description = "ID da vpc-lab-vpc-dados (saída vpc_dados_id do módulo base)."
}