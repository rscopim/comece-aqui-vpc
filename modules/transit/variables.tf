# Entradas do módulo: o main.tf da raiz passa o sufixo e os IDs que vêm das saídas do módulo base
variable "sub_rede_app_a_id" {
  type        = string
  description = "ID da vpc-lab-app-a, onde fica o anexo da VPC de aplicação."
}

variable "sufixo" {
  type        = string
  description = "O que vai no fim do nome de todo recurso (-terraform), para não se confundir com o caminho pelo console."
}

variable "tabela_app_id" {
  type        = string
  description = "ID da vpc-lab-rt-app, que ganha a rota para a VPC temporária."
}

variable "vpc_app_id" {
  type        = string
  description = "ID da vpc-lab-vpc-app."
}