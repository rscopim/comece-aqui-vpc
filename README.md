# Comece aqui: VPC pelo Terraform

A rede da Loja Trilhas na AWS, criada com Terraform no laboratório **Comece aqui: VPC** do CloudTrilhas.

## O que este projeto cria

| Módulo | Pasta | O que cria | Fica? |
|---|---|---|---|
| base | `modules/base` | Duas VPCs (aplicação e dados), sub-redes, rotas, grupos de segurança, endpoints de gateway, EC2 Instance Connect Endpoint, peering e ACL | Fica: não cobra |
| dns_logs | `modules/dns-logs` | Flow Log, grupo de logs, função do IAM e zona privada `lab.interno` | Temporário: cobra |
| nat | `modules/nat` | NAT Gateways zonal e regional, IP elástico e rota | Temporário: cobra |
| privatelink | `modules/privatelink` | Endpoint de interface do STS e o grupo dele | Temporário: cobra |
| transit | `modules/transit` | Transit Gateway, anexos, VPC temporária e rotas | Temporário: cobra |

Todo recurso tem as etiquetas `Projeto = comece-aqui-vpc`, `Caminho = terraform` e `Modulo`, e o nome termina em `-terraform`.

## Como usar

Tudo roda nesta pasta, a raiz:

```
terraform init
terraform plan
terraform apply
```

Os módulos temporários ficam desligados. Para ligar um, troque a variável dele para `true` no `terraform.tfvars` e rode `terraform apply`. Para apagar, volte para `false` e rode `terraform apply` de novo: só o que aquele módulo criou sai.

## Arquivos

- `terraform.tf`: versões do Terraform e do provider.
- `providers.tf`: região e etiquetas; uma configuração por módulo.
- `variables.tf` e `terraform.tfvars`: as entradas e os seus valores (o `terraform.tfvars` não vai para o Git).
- `locals.tf`: a região e o sufixo dos nomes.
- `main.tf`: chama os módulos.
- `outputs.tf`: os IDs que o console pede.

O state (`terraform.tfstate`) fica só no computador de quem roda: ele tem os IDs da conta e está no `.gitignore`.