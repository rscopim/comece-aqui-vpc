# O IP elástico do NAT zonal: um IPv4 público fixo, que cobra por hora em uso ou parado
resource "aws_eip" "nat" {
  domain = "vpc"
}

# O NAT zonal: mora numa zona, dentro da sub-rede pública, e sai pelo Internet Gateway dela
resource "aws_nat_gateway" "zonal" {
  # zonal é o padrão; fica escrito para comparar com o regional da Parte B
  availability_mode = "zonal"
  connectivity_type = "public"
  subnet_id         = var.sub_rede_pub_a_id
  allocation_id     = aws_eip.nat.id

  tags = {
    Name = "vpc-lab-nat${var.sufixo}"
  }
}

# O NAT regional: atende a VPC inteira, sem sub-rede. Sem availability_zone_address, fica no modo
# automático: a AWS cria e associa um IP em cada zona que ele passa a cobrir
resource "aws_nat_gateway" "regional" {
  availability_mode = "regional"
  connectivity_type = "public"
  vpc_id            = var.vpc_app_id

  tags = {
    Name = "vpc-lab-nat-regional${var.sufixo}"
  }
}