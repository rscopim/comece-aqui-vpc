# A raiz do laboratório: as versões do Terraform e do provider valem para o projeto inteiro (a raiz e os módulos)
terraform {
  # Versão mínima do Terraform: a mesma do Módulo 04 da trilha
  required_version = ">= 1.11"

  required_providers {
    # Provider da AWS, série 6, a partir da 6.32 (a versão em que conferimos os recursos deste lab)
    aws = {
      source  = "hashicorp/aws"
      version = "~> 6.32"
    }
  }
}