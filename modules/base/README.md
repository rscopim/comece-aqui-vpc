# Módulo base

A base do laboratório (módulos 02 a 06 do lab): a VPC de aplicação com seis sub-redes em duas zonas, as rotas e os gateways, os quatro grupos de segurança em cadeia, os endpoints de gateway do S3 e do DynamoDB, o EC2 Instance Connect Endpoint e a VPC de dados ligada por peering, com ACL e endpoint do S3.

- **Entradas:** `sufixo`
- **Saídas:** Os IDs das VPCs, das sub-redes, dos grupos e da tabela da aplicação (veja o `outputs.tf`).
- **Provider:** recebe a configuração da raiz (`providers.tf`); o módulo não configura provider.