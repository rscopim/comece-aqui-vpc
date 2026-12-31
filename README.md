# Comece aqui: VPC pelo Terraform

A rede da Loja Trilhas na AWS, criada com Terraform no laboratório **Comece aqui: VPC** do CloudTrilhas.

📘 **Laboratório:** [Comece aqui: VPC pelo Terraform](https://www.cloudtrilhas.com.br/extras/aprenda-vpc-tf-00.html), com o passo a passo de cada módulo, o código comentado e as conferências no console.

## O que este projeto cria

| Módulo | Pasta | O que cria | Fica? | No laboratório |
|---|---|---|---|---|
| base | `modules/base` | Duas VPCs (aplicação e dados), sub-redes, rotas, grupos de segurança, endpoints de gateway, EC2 Instance Connect Endpoint, peering e ACL | Fica: não cobra | [02](https://www.cloudtrilhas.com.br/extras/aprenda-vpc-tf-02.html) a [06](https://www.cloudtrilhas.com.br/extras/aprenda-vpc-tf-06.html) |
| dns_logs | `modules/dns-logs` | Flow Log, grupo de logs, função do IAM e zona privada `lab.interno` | Temporário: cobra | [08](https://www.cloudtrilhas.com.br/extras/aprenda-vpc-tf-08.html) |
| nat | `modules/nat` | NAT Gateways zonal e regional, IP elástico e rota | Temporário: cobra | [09](https://www.cloudtrilhas.com.br/extras/aprenda-vpc-tf-09.html) |
| privatelink | `modules/privatelink` | Endpoint de interface do STS e o grupo dele | Temporário: cobra | [10](https://www.cloudtrilhas.com.br/extras/aprenda-vpc-tf-10.html) |
| transit | `modules/transit` | Transit Gateway, anexos, VPC temporária (`10.30.0.0/16`) e rotas | Temporário: cobra | [11](https://www.cloudtrilhas.com.br/extras/aprenda-vpc-tf-11.html) |

Todo recurso tem as etiquetas `Projeto = comece-aqui-vpc`, `Caminho = terraform` e `Modulo`, e o nome termina em `-terraform`.

## Antes de começar

- Terraform e AWS CLI instalados, com credenciais de uma conta de estudo (a [trilha de Terraform](https://www.cloudtrilhas.com.br/terraform.html), módulos 01 a 04, mostra como).
- Região: `us-east-1`.

## Como usar

Tudo roda nesta pasta, a raiz:

```
terraform init
terraform plan
terraform apply
```

Os módulos temporários ficam desligados. Para ligar um, troque a variável dele para `true` no `terraform.tfvars`, rode `terraform init` (o módulo é novo) e `terraform apply`. Para apagar, volte para `false` e rode `terraform apply` de novo: só o que aquele módulo criou sai.

Para mexer em um módulo só, sem tocar no resto, use o `-target` (no PowerShell, o argumento inteiro entre aspas):

```
terraform plan '-target=module.transit'
terraform destroy '-target=module.transit'
```

## A base fica

A base (`modules/base`) não cobra e é a rede dos próximos laboratórios: o [Comece aqui: EC2 pelo Terraform](https://www.cloudtrilhas.com.br/extras/aprenda-ec2-tf-00.html) lança os servidores nela. Ele é outro projeto e só **lê** a base, pelos nomes com `-terraform` e pela etiqueta `Caminho = terraform`. Por isso, não rode `terraform destroy` na raiz enquanto for usar os próximos laboratórios.

## Arquivos

- `terraform.tf`: versões do Terraform e do provider.
- `providers.tf`: região e etiquetas; uma configuração por módulo.
- `variables.tf` e `terraform.tfvars`: as entradas e os seus valores (o `terraform.tfvars` não vai para o Git).
- `locals.tf`: a região e o sufixo dos nomes.
- `main.tf`: chama os módulos.
- `outputs.tf`: os IDs que o console pede.
- `modules/`: um módulo por assunto, cada um com o seu `README.md`.

O state (`terraform.tfstate`) fica só no computador de quem roda: ele tem os IDs da conta e está no `.gitignore`. Guarde a pasta com o state: é ele que liga este código à base na conta.