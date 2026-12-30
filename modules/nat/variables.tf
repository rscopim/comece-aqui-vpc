# Entradas do módulo: o main.tf da raiz passa o sufixo e os IDs que vêm das saídas do módulo base
variable "sub_rede_pub_a_id" {
  type        = string
  description = "ID da vpc-lab-pub-a, onde fica o NAT zonal."
}

variable "sufixo" {
  type        = string
  description = "O que vai no fim do nome de todo recurso (-terraform), para não se confundir com o caminho pelo console."
}

variable "tabela_app_id" {
  type        = string
  description = "ID da vpc-lab-rt-app, que ganha a rota 0.0.0.0/0."
}

variable "vpc_app_id" {
  type        = string
  description = "ID da vpc-lab-vpc-app, onde fica o NAT regional."
}