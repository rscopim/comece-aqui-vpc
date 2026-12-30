# A zona privada lab.interno: só responde para as duas VPCs associadas a ela
resource "aws_route53_zone" "interno" {
  name = "lab.interno"

  # Um bloco vpc para cada VPC associada (no console: VPC 1 e VPC 2)
  vpc {
    vpc_id = var.vpc_app_id
  }

  vpc {
    vpc_id = var.vpc_dados_id
  }
}