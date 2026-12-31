# Módulo com o Transit Gateway (módulo 11): diz só quais providers usa.
# A configuração do provider (região, etiquetas) fica na raiz, no providers.tf: módulo não configura provider.
terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 6.32"
    }
  }
}