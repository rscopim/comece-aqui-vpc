# vpc-lab-sg-ep: o grupo do endpoint, na VPC de dados
resource "aws_security_group" "ep" {
  name        = "vpc-lab-sg-ep${var.sufixo}"
  description = "HTTPS para o endpoint do STS"
  vpc_id      = var.vpc_dados_id

  tags = {
    Name = "vpc-lab-sg-ep${var.sufixo}"
  }
}

# Entrada: HTTPS (TCP 443) só de quem está na VPC de dados
resource "aws_vpc_security_group_ingress_rule" "ep_https" {
  security_group_id = aws_security_group.ep.id
  ip_protocol       = "tcp"
  from_port         = 443
  to_port           = 443
  cidr_ipv4         = "10.20.0.0/16"
}

# Saída: a padrão do console (todo o tráfego para 0.0.0.0/0), que o Terraform não cria sozinho
resource "aws_vpc_security_group_egress_rule" "ep_livre" {
  security_group_id = aws_security_group.ep.id
  ip_protocol       = "-1"
  cidr_ipv4         = "0.0.0.0/0"
}