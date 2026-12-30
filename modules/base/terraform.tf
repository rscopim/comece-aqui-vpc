# Módulo com a base (módulos 02 a 06): diz só quais providers usa.
# A configuração do provider (região, etiquetas) fica na raiz, no providers.tf: módulo não configura provider.
terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 6.32"
    }
  }
}