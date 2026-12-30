# O endpoint de interface do STS: uma interface de rede na dados-a, que cobra por hora
resource "aws_vpc_endpoint" "sts" {
  vpc_id            = var.vpc_dados_id
  service_name      = "com.amazonaws.us-east-1.sts"
  vpc_endpoint_type = "Interface"

  # Só uma zona: cada sub-rede listada cria uma interface e cobra uma hora a mais
  subnet_ids         = [var.sub_rede_dados_a_id]
  security_group_ids = [aws_security_group.ep.id]

  # A VPC de dados é só IPv4
  ip_address_type = "ipv4"

  # DNS privado: o nome normal do STS passa a apontar para o endpoint, dentro da VPC
  private_dns_enabled = true

  dns_options {
    dns_record_ip_type = "ipv4"
  }

  # Sem policy: vale o "Acesso total" do console. Quem passa ainda precisa de permissão no IAM

  tags = {
    Name = "vpc-lab-ep-sts${var.sufixo}"
  }
}