# vpc-lab-sg-eice: o grupo do EC2 Instance Connect Endpoint (a entrada administrativa)
resource "aws_security_group" "eice" {
  name        = "vpc-lab-sg-eice${var.sufixo}"
  description = "Saida SSH do EICE para VPC"
  vpc_id      = aws_vpc.app.id

  tags = {
    Name = "vpc-lab-sg-eice${var.sufixo}"
  }
}

# Nenhuma regra de entrada no eice. Na saída, só SSH para dentro da VPC
resource "aws_vpc_security_group_egress_rule" "eice_ssh" {
  security_group_id = aws_security_group.eice.id
  description       = "SSH para a VPC"
  ip_protocol       = "tcp"
  from_port         = 22
  to_port           = 22
  cidr_ipv4         = "10.10.0.0/16"
}

# vpc-lab-sg-web: a camada pública
resource "aws_security_group" "web" {
  name        = "vpc-lab-sg-web${var.sufixo}"
  description = "Web publico HTTP HTTPS e SSH pelo EICE"
  vpc_id      = aws_vpc.app.id

  tags = {
    Name = "vpc-lab-sg-web${var.sufixo}"
  }
}

# HTTP e HTTPS de qualquer IPv4 e de qualquer IPv6: quatro regras, uma para cada par porta × versão
locals {
  web_publico = {
    "http-ipv4"  = { porta = 80, ipv4 = "0.0.0.0/0", ipv6 = null }
    "http-ipv6"  = { porta = 80, ipv4 = null, ipv6 = "::/0" }
    "https-ipv4" = { porta = 443, ipv4 = "0.0.0.0/0", ipv6 = null }
    "https-ipv6" = { porta = 443, ipv4 = null, ipv6 = "::/0" }
  }
}

resource "aws_vpc_security_group_ingress_rule" "web_publico" {
  for_each = local.web_publico

  security_group_id = aws_security_group.web.id
  ip_protocol       = "tcp"
  from_port         = each.value.porta
  to_port           = each.value.porta
  # Cada regra usa só um dos dois campos; o null deixa o outro em branco
  cidr_ipv4 = each.value.ipv4
  cidr_ipv6 = each.value.ipv6
}

# SSH no web: só de quem usa o grupo do EICE (a origem é um grupo, não uma faixa de IP)
resource "aws_vpc_security_group_ingress_rule" "web_ssh" {
  security_group_id            = aws_security_group.web.id
  ip_protocol                  = "tcp"
  from_port                    = 22
  to_port                      = 22
  referenced_security_group_id = aws_security_group.eice.id
}

# vpc-lab-sg-app: a camada de aplicação
resource "aws_security_group" "app" {
  name        = "vpc-lab-sg-app${var.sufixo}"
  description = "Aplicacao 8080 a partir da web e SSH pelo EICE"
  vpc_id      = aws_vpc.app.id

  tags = {
    Name = "vpc-lab-sg-app${var.sufixo}"
  }
}

# TCP 8080 só de quem usa o grupo web
resource "aws_vpc_security_group_ingress_rule" "app_8080" {
  security_group_id            = aws_security_group.app.id
  ip_protocol                  = "tcp"
  from_port                    = 8080
  to_port                      = 8080
  referenced_security_group_id = aws_security_group.web.id
}

# SSH só de quem usa o grupo do EICE
resource "aws_vpc_security_group_ingress_rule" "app_ssh" {
  security_group_id            = aws_security_group.app.id
  ip_protocol                  = "tcp"
  from_port                    = 22
  to_port                      = 22
  referenced_security_group_id = aws_security_group.eice.id
}

# vpc-lab-sg-db: a camada de banco
resource "aws_security_group" "db" {
  name        = "vpc-lab-sg-db${var.sufixo}"
  description = "Aurora MYSQL a partir da aplicacao"
  vpc_id      = aws_vpc.app.id

  tags = {
    Name = "vpc-lab-sg-db${var.sufixo}"
  }
}

# TCP 3306 (MySQL e Aurora MySQL) só de quem usa o grupo da aplicação
resource "aws_vpc_security_group_ingress_rule" "db_mysql" {
  security_group_id            = aws_security_group.db.id
  ip_protocol                  = "tcp"
  from_port                    = 3306
  to_port                      = 3306
  referenced_security_group_id = aws_security_group.app.id
}

# A saída padrão do console (todo o tráfego, IPv4 e IPv6) nos grupos web, app e db.
# O Terraform apaga a saída que a AWS cria sozinha: por isso ela é escrita aqui
locals {
  saida_livre = {
    web = aws_security_group.web.id
    app = aws_security_group.app.id
    db  = aws_security_group.db.id
  }
}

resource "aws_vpc_security_group_egress_rule" "livre_ipv4" {
  for_each = local.saida_livre

  security_group_id = each.value
  ip_protocol       = "-1"
  cidr_ipv4         = "0.0.0.0/0"
}

resource "aws_vpc_security_group_egress_rule" "livre_ipv6" {
  for_each = local.saida_livre

  security_group_id = each.value
  ip_protocol       = "-1"
  cidr_ipv6         = "::/0"
}