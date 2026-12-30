# Entradas do módulo: o main.tf da raiz passa o sufixo e os IDs que vêm das saídas do módulo base
variable "sub_rede_dados_a_id" {
  type        = string
  description = "ID da vpc-lab-dados-a, onde fica a interface do endpoint."
}

variable "sufixo" {
  type        = string
  description = "O que vai no fim do nome de todo recurso (-terraform), para não se confundir com o caminho pelo console."
}

variable "vpc_dados_id" {
  type        = string
  description = "ID da vpc-lab-vpc-dados."
}