# Entradas do módulo base: vêm do main.tf da raiz
variable "sufixo" {
  type        = string
  description = "O que vai no fim do nome de todo recurso (-terraform), para não se confundir com o caminho pelo console."
}