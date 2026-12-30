# Internet Gateway: a porta da VPC para a internet, nos dois sentidos (IPv4 e IPv6)
resource "aws_internet_gateway" "igw" {
  vpc_id = aws_vpc.app.id

  tags = {
    Name = "vpc-lab-igw${var.sufixo}"
  }
}

# Egress-only Internet Gateway: deixa sair por IPv6, sem deixar a internet entrar
resource "aws_egress_only_internet_gateway" "eigw" {
  vpc_id = aws_vpc.app.id

  tags = {
    Name = "vpc-lab-eigw${var.sufixo}"
  }
}

# A tabela principal já existe (nasceu com a VPC): aqui ela só ganha um nome e continua sem saída
resource "aws_default_route_table" "principal" {
  default_route_table_id = aws_vpc.app.default_route_table_id

  tags = {
    Name = "vpc-lab-rt-principal${var.sufixo}"
  }
}

# As três tabelas das camadas: nascem só com as rotas local (IPv4 e IPv6)
resource "aws_route_table" "pub" {
  vpc_id = aws_vpc.app.id

  tags = {
    Name = "vpc-lab-rt-pub${var.sufixo}"
  }
}

resource "aws_route_table" "app" {
  vpc_id = aws_vpc.app.id

  tags = {
    Name = "vpc-lab-rt-app${var.sufixo}"
  }
}

resource "aws_route_table" "db" {
  vpc_id = aws_vpc.app.id

  tags = {
    Name = "vpc-lab-rt-db${var.sufixo}"
  }
}

# Camada pública: todo IPv4 (0.0.0.0/0) sai pelo Internet Gateway
resource "aws_route" "pub_ipv4" {
  route_table_id         = aws_route_table.pub.id
  destination_cidr_block = "0.0.0.0/0"
  gateway_id             = aws_internet_gateway.igw.id
}

# Camada pública: todo IPv6 (::/0) também sai pelo Internet Gateway
resource "aws_route" "pub_ipv6" {
  route_table_id              = aws_route_table.pub.id
  destination_ipv6_cidr_block = "::/0"
  gateway_id                  = aws_internet_gateway.igw.id
}

# Camada de aplicação: só o IPv6 sai, e pelo egress-only (quem está fora não inicia conexão)
resource "aws_route" "app_ipv6" {
  route_table_id              = aws_route_table.app.id
  destination_ipv6_cidr_block = "::/0"
  egress_only_gateway_id      = aws_egress_only_internet_gateway.eigw.id
}

# A camada de banco não ganha rota nenhuma: fica só com as rotas local

# Qual tabela cada camada usa
locals {
  tabela_da_camada = {
    pub = aws_route_table.pub.id
    app = aws_route_table.app.id
    db  = aws_route_table.db.id
  }
}

# Associa cada uma das seis sub-redes à tabela da camada dela
resource "aws_route_table_association" "app" {
  for_each = local.sub_redes

  subnet_id      = aws_subnet.app[each.key].id
  route_table_id = local.tabela_da_camada[each.value.camada]
}