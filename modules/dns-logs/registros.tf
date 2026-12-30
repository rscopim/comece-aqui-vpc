# Registro A: dados.lab.interno aponta para o IP do ambiente de dados, guardado por até 60 segundos
resource "aws_route53_record" "dados" {
  zone_id = aws_route53_zone.interno.zone_id
  name    = "dados.lab.interno"
  type    = "A"
  ttl     = 60
  records = [var.ip_dados]

  # Sem o IP, o registro não tem para onde apontar: o plan para aqui, antes de chegar na AWS
  lifecycle {
    precondition {
      condition     = var.ip_dados != null
      error_message = "Falta o ip_dados no terraform.tfvars da raiz (módulo 08, parte B)."
    }
  }
}

# Registro A: app.lab.interno aponta para o IP do ambiente da aplicação
resource "aws_route53_record" "app" {
  zone_id = aws_route53_zone.interno.zone_id
  name    = "app.lab.interno"
  type    = "A"
  ttl     = 60
  records = [var.ip_app]

  # Sem o IP, o registro não tem para onde apontar: o plan para aqui, antes de chegar na AWS
  lifecycle {
    precondition {
      condition     = var.ip_app != null
      error_message = "Falta o ip_app no terraform.tfvars da raiz (módulo 08, parte B)."
    }
  }
}