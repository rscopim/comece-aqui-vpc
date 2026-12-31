# Anexo da VPC de aplicação: uma interface do Transit Gateway na vpc-lab-app-a (só a zona us-east-1a)
resource "aws_ec2_transit_gateway_vpc_attachment" "app" {
  transit_gateway_id = aws_ec2_transit_gateway.lab.id
  vpc_id             = var.vpc_app_id
  subnet_ids         = [var.sub_rede_app_a_id]

  tags = {
    Name = "vpc-lab-tgw-att-app${var.sufixo}"
  }
}

# Anexo da VPC temporária, na vpc-lab-temp-a
resource "aws_ec2_transit_gateway_vpc_attachment" "temp" {
  transit_gateway_id = aws_ec2_transit_gateway.lab.id
  vpc_id             = aws_vpc.temp.id
  subnet_ids         = [aws_subnet.temp_a.id]

  tags = {
    Name = "vpc-lab-tgw-att-temp${var.sufixo}"
  }
}