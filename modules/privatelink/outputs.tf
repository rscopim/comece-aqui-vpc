# O primeiro nome DNS do endpoint: é o valor que vai no quadro vpce-0d36997de2ca862a3-r30chtac.sts.us-east-1.vpce.amazonaws.com da página
output "dns_endpoint" {
  description = "Primeiro nome DNS do vpc-lab-ep-sts."
  value       = aws_vpc_endpoint.sts.dns_entry[0].dns_name
}