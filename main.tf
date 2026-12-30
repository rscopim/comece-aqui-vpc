# O ponto de entrada do laboratório: chama os módulos. O init, o plan e o apply rodam aqui, na raiz.

# A base (módulos 02 a 06): fica sempre ligada. Usa a configuração padrão do provider
module "base" {
  source = "./modules/base"

  sufixo = local.sufixo
}