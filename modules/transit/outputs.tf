# Os IDs que o CloudShell pede ao criar o ambiente vpc-lab-cs-temp
output "vpc_temp_id" {
  description = "ID da vpc-lab-vpc-temp."
  value       = aws_vpc.temp.id
}

output "sub_rede_temp_a" {
  description = "ID da vpc-lab-temp-a."
  value       = aws_subnet.temp_a.id
}

output "grupo_temp" {
  description = "ID do vpc-lab-sg-temp."
  value       = aws_security_group.temp.id
}