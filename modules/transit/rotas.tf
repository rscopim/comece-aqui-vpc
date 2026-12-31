# Ida: da camada de aplicação para a VPC temporária, pelo Transit Gateway
resource "aws_route" "app_para_temp" {
  route_table_id         = var.tabela_app_id
  destination_cidr_block = "10.30.0.0/16"
  transit_gateway_id     = aws_ec2_transit_gateway.lab.id

  # A rota só funciona com o anexo da aplicação pronto
  depends_on = [aws_ec2_transit_gateway_vpc_attachment.app]
}

# Volta: da VPC temporária para a de aplicação. Sem ela, o pedido chega e a resposta não volta
resource "aws_route" "temp_para_app" {
  route_table_id         = aws_route_table.temp.id
  destination_cidr_block = "10.10.0.0/16"
  transit_gateway_id     = aws_ec2_transit_gateway.lab.id

  depends_on = [aws_ec2_transit_gateway_vpc_attachment.temp]
}