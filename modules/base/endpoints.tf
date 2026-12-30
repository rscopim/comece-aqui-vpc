# Endpoints de gateway do S3 e do DynamoDB: gratuitos, entram como rotas nas tabelas app e db
resource "aws_vpc_endpoint" "gw_s3" {
  vpc_id            = aws_vpc.app.id
  service_name      = "com.amazonaws.us-east-1.s3"
  vpc_endpoint_type = "Gateway"
  # Só as tabelas das camadas privadas: a principal e a pública ficam de fora
  route_table_ids = [aws_route_table.app.id, aws_route_table.db.id]
  # Sem policy: vale a política "Acesso total", a mesma do console

  tags = {
    Name = "vpc-lab-gw-s3${var.sufixo}"
  }
}

resource "aws_vpc_endpoint" "gw_dynamodb" {
  vpc_id            = aws_vpc.app.id
  service_name      = "com.amazonaws.us-east-1.dynamodb"
  vpc_endpoint_type = "Gateway"
  route_table_ids   = [aws_route_table.app.id, aws_route_table.db.id]

  tags = {
    Name = "vpc-lab-gw-dynamodb${var.sufixo}"
  }
}

# EC2 Instance Connect Endpoint: SSH para instâncias privadas, sem IP público
resource "aws_ec2_instance_connect_endpoint" "eice" {
  subnet_id          = aws_subnet.app["vpc-lab-app-a"].id
  security_group_ids = [aws_security_group.eice.id]
  # A sub-rede tem IPv4 e IPv6: o endpoint fala os dois
  ip_address_type = "dualstack"
  # Usa o IP do próprio endpoint como origem (o "Preservar IP do cliente" desmarcado)
  preserve_client_ip = false

  tags = {
    Name = "vpc-lab-eice${var.sufixo}"
  }
}