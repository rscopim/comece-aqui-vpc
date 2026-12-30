# As entradas da raiz. Os módulos temporários acrescentam aqui a variável que os liga.

# As etiquetas de todo o lab: o providers.tf põe estas tags em todo recurso que aceita tags
variable "tags" {
  type        = map(string)
  description = "Etiquetas aplicadas a todos os recursos do lab."

  default = {
    Projeto = "comece-aqui-vpc"
    Caminho = "terraform" # o identificador de tudo o que foi criado pelo Terraform
  }
}