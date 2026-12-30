# A saída IPv4 da camada de aplicação: todo 0.0.0.0/0 agora vai para o NAT regional
resource "aws_route" "app_ipv4" {
  route_table_id         = var.tabela_app_id
  destination_cidr_block = "0.0.0.0/0"
  nat_gateway_id         = aws_nat_gateway.regional.id
}