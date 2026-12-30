# A VPC de aplicação: IPv4 10.10.0.0/16 e um bloco IPv6 /56 fornecido pela Amazon
resource "aws_vpc" "app" {
  cidr_block = "10.10.0.0/16"

  # Pede à AWS um bloco IPv6 /56 (no console: "Bloco CIDR IPv6 fornecido pela Amazon")
  assign_generated_ipv6_cidr_block = true

  # Resolução de DNS (já vem ligada) e nomes de host DNS (vem desligado: é o Passo 2 do console)
  enable_dns_support   = true
  enable_dns_hostnames = true

  tags = {
    Name = "vpc-lab-vpc-app${var.sufixo}"
  }
}

# As seis sub-redes num mapa: nome => faixa IPv4, número do /64 IPv6 (em hexadecimal), zona e camada
locals {
  sub_redes = {
    "vpc-lab-pub-a" = { ipv4 = "10.10.1.0/24", ipv6 = "01", zona = "us-east-1a", camada = "pub" }
    "vpc-lab-pub-b" = { ipv4 = "10.10.2.0/24", ipv6 = "02", zona = "us-east-1b", camada = "pub" }
    "vpc-lab-app-a" = { ipv4 = "10.10.11.0/24", ipv6 = "11", zona = "us-east-1a", camada = "app" }
    "vpc-lab-app-b" = { ipv4 = "10.10.12.0/24", ipv6 = "12", zona = "us-east-1b", camada = "app" }
    "vpc-lab-db-a"  = { ipv4 = "10.10.21.0/24", ipv6 = "21", zona = "us-east-1a", camada = "db" }
    "vpc-lab-db-b"  = { ipv4 = "10.10.22.0/24", ipv6 = "22", zona = "us-east-1b", camada = "db" }
  }
}

# Uma sub-rede para cada item do mapa (for_each): each.key é o nome e each.value, o resto
resource "aws_subnet" "app" {
  for_each = local.sub_redes

  vpc_id            = aws_vpc.app.id
  availability_zone = each.value.zona
  cidr_block        = each.value.ipv4

  # Um /64 de dentro do /56 da VPC: 8 bits a mais, e o número vira o fim do 4º grupo (…b111::/64)
  ipv6_cidr_block = cidrsubnet(aws_vpc.app.ipv6_cidr_block, 8, parseint(each.value.ipv6, 16))

  # IPv4 público automático: só na camada pública
  map_public_ip_on_launch = each.value.camada == "pub"

  # IPv6 automático: na pública e na de aplicação (a de banco fica sem)
  assign_ipv6_address_on_creation = each.value.camada != "db"

  tags = {
    Name = "${each.key}${var.sufixo}"
  }
}