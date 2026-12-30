# Valores calculados uma vez e usados em vários lugares da raiz
locals {
  # A região do laboratório inteiro: o Norte da Virgínia
  regiao = "us-east-1"

  # O identificador do caminho vai no fim do nome de todo recurso (vpc-lab-vpc-app-terraform, por exemplo)
  sufixo = "-${var.tags["Caminho"]}"
}