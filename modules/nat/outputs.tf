# A tabela de rotas que a AWS cria para o NAT regional (Parte B, passo 4)
output "tabela_do_regional" {
  description = "ID da tabela de rotas que a AWS criou para o vpc-lab-nat-regional."
  value       = aws_nat_gateway.regional.route_table_id
}