# As saídas da raiz, em ordem alfabética: repassam as saídas dos módulos (o terraform output só mostra as da raiz)

output "grupo_dados" {
  description = "ID do vpc-lab-sg-dados."
  value       = module.base.grupo_dados
}

output "grupos" {
  description = "ID de cada grupo de segurança da vpc-lab-vpc-app."
  value       = module.base.grupos
}

output "sub_redes" {
  description = "ID de cada sub-rede da vpc-lab-vpc-app."
  value       = module.base.sub_redes
}

output "sub_redes_dados" {
  description = "ID de cada sub-rede da vpc-lab-vpc-dados."
  value       = module.base.sub_redes_dados
}

output "vpc_app_id" {
  description = "ID da vpc-lab-vpc-app."
  value       = module.base.vpc_app_id
}

output "vpc_app_ipv6" {
  description = "Bloco IPv6 /56 que a AWS deu para a vpc-lab-vpc-app."
  value       = module.base.vpc_app_ipv6
}

output "vpc_dados_id" {
  description = "ID da vpc-lab-vpc-dados."
  value       = module.base.vpc_dados_id
}

# Saída do módulo nat: one() devolve o valor com o módulo ligado e null com ele desligado (count = 0)
output "tabela_do_regional" {
  description = "Tabela de rotas que a AWS criou para o NAT regional (módulo 09; null com o módulo desligado)."
  value       = one(module.nat[*].tabela_do_regional)
}

# Saída do módulo privatelink
output "dns_endpoint" {
  description = "Primeiro nome DNS do vpc-lab-ep-sts (módulo 10; null com o módulo desligado)."
  value       = one(module.privatelink[*].dns_endpoint)
}

# Saídas do módulo transit: os IDs que o CloudShell pede
output "grupo_temp" {
  description = "ID do vpc-lab-sg-temp (módulo 11)."
  value       = one(module.transit[*].grupo_temp)
}

output "sub_rede_temp_a" {
  description = "ID da vpc-lab-temp-a (módulo 11)."
  value       = one(module.transit[*].sub_rede_temp_a)
}

output "vpc_temp_id" {
  description = "ID da vpc-lab-vpc-temp (módulo 11)."
  value       = one(module.transit[*].vpc_temp_id)
}