# A VPC de dados: só IPv4, 10.20.0.0/16, com nomes de host DNS ligados
resource "aws_vpc" "dados" {
  cidr_block           = "10.20.0.0/16"
  enable_dns_support   = true
  enable_dns_hostnames = true

  tags = {
    Name = "vpc-lab-vpc-dados${var.sufixo}"
  }
}

# As duas sub-redes de dados, uma em cada zona, sem IP automático
locals {
  sub_redes_dados = {
    "vpc-lab-dados-a" = { ipv4 = "10.20.1.0/24", zona = "us-east-1a" }
    "vpc-lab-dados-b" = { ipv4 = "10.20.2.0/24", zona = "us-east-1b" }
  }
}

resource "aws_subnet" "dados" {
  for_each = local.sub_redes_dados

  vpc_id            = aws_vpc.dados.id
  availability_zone = each.value.zona
  cidr_block        = each.value.ipv4

  tags = {
    Name = "${each.key}${var.sufixo}"
  }
}

# A tabela da VPC de dados, com as duas sub-redes associadas
resource "aws_route_table" "dados" {
  vpc_id = aws_vpc.dados.id

  tags = {
    Name = "vpc-lab-rt-dados${var.sufixo}"
  }
}

resource "aws_route_table_association" "dados" {
  for_each = local.sub_redes_dados

  subnet_id      = aws_subnet.dados[each.key].id
  route_table_id = aws_route_table.dados.id
}

# O peering: mesma conta e mesma região, então auto_accept pede e aceita de uma vez
resource "aws_vpc_peering_connection" "app_dados" {
  vpc_id      = aws_vpc.app.id
  peer_vpc_id = aws_vpc.dados.id
  auto_accept = true

  tags = {
    Name = "vpc-lab-pcx-app-dados${var.sufixo}"
  }
}

# DNS do peering: os dois lados resolvem os nomes privados do outro (Editar configurações de DNS)
resource "aws_vpc_peering_connection_options" "app_dados" {
  vpc_peering_connection_id = aws_vpc_peering_connection.app_dados.id

  requester {
    allow_remote_vpc_dns_resolution = true
  }

  accepter {
    allow_remote_vpc_dns_resolution = true
  }
}

# As rotas de ida e de volta: só a camada de aplicação enxerga a VPC de dados
resource "aws_route" "app_para_dados" {
  route_table_id            = aws_route_table.app.id
  destination_cidr_block    = "10.20.0.0/16"
  vpc_peering_connection_id = aws_vpc_peering_connection.app_dados.id
}

resource "aws_route" "dados_para_app" {
  route_table_id            = aws_route_table.dados.id
  destination_cidr_block    = "10.10.0.0/16"
  vpc_peering_connection_id = aws_vpc_peering_connection.app_dados.id
}

# vpc-lab-sg-dados: HTTP só de quem usa o vpc-lab-sg-app (um grupo de outra VPC, pelo peering)
resource "aws_security_group" "dados" {
  name        = "vpc-lab-sg-dados${var.sufixo}"
  description = "Dados HTTP a partir da aplicacao"
  vpc_id      = aws_vpc.dados.id

  tags = {
    Name = "vpc-lab-sg-dados${var.sufixo}"
  }
}

resource "aws_vpc_security_group_ingress_rule" "dados_http" {
  security_group_id            = aws_security_group.dados.id
  ip_protocol                  = "tcp"
  from_port                    = 80
  to_port                      = 80
  referenced_security_group_id = aws_security_group.app.id
  # O grupo só pode ser citado depois que o peering estiver ativo
  depends_on = [aws_vpc_peering_connection.app_dados]
}

# Todos os ICMP IPv4 (ping) vindos da VPC de aplicação: -1 nas portas quer dizer todos os tipos
resource "aws_vpc_security_group_ingress_rule" "dados_icmp" {
  security_group_id = aws_security_group.dados.id
  ip_protocol       = "icmp"
  from_port         = -1
  to_port           = -1
  cidr_ipv4         = "10.10.0.0/16"
}

# A saída padrão do console nesta VPC só IPv4: todo o tráfego para 0.0.0.0/0
resource "aws_vpc_security_group_egress_rule" "dados_livre" {
  security_group_id = aws_security_group.dados.id
  ip_protocol       = "-1"
  cidr_ipv4         = "0.0.0.0/0"
}

# A ACL da VPC de dados: as regras e as sub-redes vão no mesmo recurso,
# então ela nunca fica associada sem regras (o cuidado que o console pede à mão)
resource "aws_network_acl" "dados" {
  vpc_id     = aws_vpc.dados.id
  subnet_ids = [for s in aws_subnet.dados : s.id]

  # Entrada 90 e 91: a camada pública nunca entra (zonas A e B)
  ingress {
    rule_no    = 90
    action     = "deny"
    protocol   = "-1"
    cidr_block = "10.10.1.0/24"
    from_port  = 0
    to_port    = 0
  }

  ingress {
    rule_no    = 91
    action     = "deny"
    protocol   = "-1"
    cidr_block = "10.10.2.0/24"
    from_port  = 0
    to_port    = 0
  }

  # Entrada 100: o serviço de dados (HTTP 80) a partir da VPC de aplicação
  ingress {
    rule_no    = 100
    action     = "allow"
    protocol   = "tcp"
    cidr_block = "10.10.0.0/16"
    from_port  = 80
    to_port    = 80
  }

  # Entrada 110: ping (todos os ICMP IPv4) da VPC de aplicação
  ingress {
    rule_no    = 110
    action     = "allow"
    protocol   = "icmp"
    cidr_block = "10.10.0.0/16"
    from_port  = 0
    to_port    = 0
    icmp_type  = -1
    icmp_code  = -1
  }

  # Entrada 120: respostas às conexões que saem (portas efêmeras)
  ingress {
    rule_no    = 120
    action     = "allow"
    protocol   = "tcp"
    cidr_block = "0.0.0.0/0"
    from_port  = 1024
    to_port    = 65535
  }

  # Saída 100: respostas para a VPC de aplicação (portas efêmeras)
  egress {
    rule_no    = 100
    action     = "allow"
    protocol   = "tcp"
    cidr_block = "10.10.0.0/16"
    from_port  = 1024
    to_port    = 65535
  }

  # Saída 110: HTTPS para fora (o endpoint de gateway do S3 e as APIs da AWS)
  egress {
    rule_no    = 110
    action     = "allow"
    protocol   = "tcp"
    cidr_block = "0.0.0.0/0"
    from_port  = 443
    to_port    = 443
  }

  # Saída 120: ping de volta para a VPC de aplicação
  egress {
    rule_no    = 120
    action     = "allow"
    protocol   = "icmp"
    cidr_block = "10.10.0.0/16"
    from_port  = 0
    to_port    = 0
    icmp_type  = -1
    icmp_code  = -1
  }

  tags = {
    Name = "vpc-lab-acl-dados${var.sufixo}"
  }
}

# O endpoint de gateway do S3 da VPC de dados, na tabela vpc-lab-rt-dados
resource "aws_vpc_endpoint" "gw_s3_dados" {
  vpc_id            = aws_vpc.dados.id
  service_name      = "com.amazonaws.us-east-1.s3"
  vpc_endpoint_type = "Gateway"
  route_table_ids   = [aws_route_table.dados.id]

  tags = {
    Name = "vpc-lab-gw-s3-dados${var.sufixo}"
  }
}