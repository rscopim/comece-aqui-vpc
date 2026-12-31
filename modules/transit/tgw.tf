# O Transit Gateway: um roteador regional que liga várias VPCs (cobra por anexo, por hora)
resource "aws_ec2_transit_gateway" "lab" {
  description = "Laboratorio VPC - temporario"

  # Os valores abaixo são os padrões do console, escritos para você comparar com a tela
  dns_support                        = "enable"
  security_group_referencing_support = "disable"
  vpn_ecmp_support                   = "enable"
  default_route_table_association    = "enable"
  default_route_table_propagation    = "enable"
  multicast_support                  = "disable"

  tags = {
    Name = "vpc-lab-tgw${var.sufixo}"
  }
}