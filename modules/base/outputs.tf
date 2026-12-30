# Saídas da base (agora com os grupos e a VPC de dados): os IDs que o console pede (CloudShell, conferências) e os próximos módulos usam
output "vpc_app_id" {
  description = "ID da vpc-lab-vpc-app."
  value       = aws_vpc.app.id
}

output "vpc_app_ipv6" {
  description = "Bloco IPv6 /56 que a AWS deu para a vpc-lab-vpc-app."
  value       = aws_vpc.app.ipv6_cidr_block
}

# for: monta um mapa nome => ID com as seis sub-redes
output "sub_redes" {
  description = "ID de cada sub-rede da vpc-lab-vpc-app."
  value       = { for nome, s in aws_subnet.app : nome => s.id }
}

# Os IDs dos grupos: o CloudShell (módulo 07) pede o grupo de cada ambiente
output "grupos" {
  description = "ID de cada grupo de segurança da vpc-lab-vpc-app."
  value = {
    "vpc-lab-sg-eice" = aws_security_group.eice.id
    "vpc-lab-sg-web"  = aws_security_group.web.id
    "vpc-lab-sg-app"  = aws_security_group.app.id
    "vpc-lab-sg-db"   = aws_security_group.db.id
  }
}

# A tabela da camada de aplicação: os módulos nat e transit põem rotas nela
output "tabela_app_id" {
  description = "ID da vpc-lab-rt-app."
  value       = aws_route_table.app.id
}

output "vpc_dados_id" {
  description = "ID da vpc-lab-vpc-dados."
  value       = aws_vpc.dados.id
}

output "sub_redes_dados" {
  description = "ID de cada sub-rede da vpc-lab-vpc-dados."
  value       = { for nome, s in aws_subnet.dados : nome => s.id }
}

output "grupo_dados" {
  description = "ID do vpc-lab-sg-dados."
  value       = aws_security_group.dados.id
}