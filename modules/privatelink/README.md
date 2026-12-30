# Módulo privatelink

Módulo 10 do lab: o endpoint de interface do STS na VPC de dados, com DNS privado, e o grupo de segurança dele.

- **Entradas:** `sub_rede_dados_a_id`, `sufixo` e `vpc_dados_id`.
- **Saídas:** `dns_endpoint`.
- **Provider:** recebe a configuração da raiz (`providers.tf`); o módulo não configura provider.