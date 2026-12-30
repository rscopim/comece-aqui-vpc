# Saídas da base: os IDs que o console pede (CloudShell, conferências) e os próximos módulos usam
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