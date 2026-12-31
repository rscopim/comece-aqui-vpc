# O ponto de entrada do laboratório: chama os módulos. O init, o plan e o apply rodam aqui, na raiz.

# A base (módulos 02 a 06): fica sempre ligada. Usa a configuração padrão do provider
module "base" {
  source = "./modules/base"

  sufixo = local.sufixo
}

# Módulo 08: o Flow Log e o DNS privado. Liga com dns_logs = true no terraform.tfvars; com false, o apply apaga
module "dns_logs" {
  source = "./modules/dns-logs"
  count  = var.dns_logs ? 1 : 0 # 1 = criar o módulo; 0 = não ter nada dele

  # O módulo usa a configuração do provider com Modulo = "dns-logs"
  providers = {
    aws = aws.dns_logs
  }

  ip_app       = var.ip_app # os IPs do terraform.tfvars
  ip_dados     = var.ip_dados
  sufixo       = local.sufixo
  vpc_app_id   = module.base.vpc_app_id # as saídas da base: o Terraform sabe que a base vem primeiro
  vpc_dados_id = module.base.vpc_dados_id
}

# Módulo 09: os NAT Gateways. Liga com nat = true
module "nat" {
  source = "./modules/nat"
  count  = var.nat ? 1 : 0

  providers = {
    aws = aws.nat
  }

  sub_rede_pub_a_id = module.base.sub_redes["vpc-lab-pub-a"]
  sufixo            = local.sufixo
  tabela_app_id     = module.base.tabela_app_id
  vpc_app_id        = module.base.vpc_app_id
}

# Módulo 10: o endpoint de interface do STS. Liga com privatelink = true
module "privatelink" {
  source = "./modules/privatelink"
  count  = var.privatelink ? 1 : 0

  providers = {
    aws = aws.privatelink
  }

  sub_rede_dados_a_id = module.base.sub_redes_dados["vpc-lab-dados-a"]
  sufixo              = local.sufixo
  vpc_dados_id        = module.base.vpc_dados_id
}

# Módulo 11: o Transit Gateway e a VPC temporária. Liga com transit = true
module "transit" {
  source = "./modules/transit"
  count  = var.transit ? 1 : 0

  providers = {
    aws = aws.transit
  }

  sub_rede_app_a_id = module.base.sub_redes["vpc-lab-app-a"]
  sufixo            = local.sufixo
  tabela_app_id     = module.base.tabela_app_id
  vpc_app_id        = module.base.vpc_app_id
}