# Como falar com a AWS. Só a raiz configura provider: cada módulo recebe a configuração dele no main.tf.
# A etiqueta Modulo diz de qual módulo o recurso veio. Cada módulo temporário acrescenta aqui a configuração dele.

# A configuração padrão: a do módulo base (módulos 02 a 06)
provider "aws" {
  region = local.regiao

  default_tags {
    tags = merge(var.tags, { Modulo = "base" })
  }
}