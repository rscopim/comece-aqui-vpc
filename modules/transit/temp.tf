# A VPC temporária: só IPv4, 10.30.0.0/16
resource "aws_vpc" "temp" {
  cidr_block = "10.30.0.0/16"

  tags = {
    Name = "vpc-lab-vpc-temp${var.sufixo}"
  }
}

# A única sub-rede, na zona us-east-1a
resource "aws_subnet" "temp_a" {
  vpc_id            = aws_vpc.temp.id
  availability_zone = "us-east-1a"
  cidr_block        = "10.30.1.0/24"

  tags = {
    Name = "vpc-lab-temp-a${var.sufixo}"
  }
}

# A tabela da VPC temporária, associada (explicitamente) à vpc-lab-temp-a
resource "aws_route_table" "temp" {
  vpc_id = aws_vpc.temp.id

  tags = {
    Name = "vpc-lab-rt-temp${var.sufixo}"
  }
}

resource "aws_route_table_association" "temp_a" {
  subnet_id      = aws_subnet.temp_a.id
  route_table_id = aws_route_table.temp.id
}

# vpc-lab-sg-temp: HTTP só a partir da VPC de aplicação (pela faixa, não pelo grupo)
resource "aws_security_group" "temp" {
  name        = "vpc-lab-sg-temp${var.sufixo}"
  description = "HTTP a partir da VPC de aplicacao"
  vpc_id      = aws_vpc.temp.id

  tags = {
    Name = "vpc-lab-sg-temp${var.sufixo}"
  }
}

resource "aws_vpc_security_group_ingress_rule" "temp_http" {
  security_group_id = aws_security_group.temp.id
  ip_protocol       = "tcp"
  from_port         = 80
  to_port           = 80
  cidr_ipv4         = "10.10.0.0/16"
}

# Saída: a padrão do console (todo o tráfego para 0.0.0.0/0), que o Terraform não cria sozinho
resource "aws_vpc_security_group_egress_rule" "temp_livre" {
  security_group_id = aws_security_group.temp.id
  ip_protocol       = "-1"
  cidr_ipv4         = "0.0.0.0/0"
}