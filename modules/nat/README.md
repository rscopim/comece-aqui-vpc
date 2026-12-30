# Módulo nat

Módulo 09 do lab: o NAT Gateway zonal (com IP elástico), o NAT regional e a rota `0.0.0.0/0` da tabela de aplicação.

- **Entradas:** `sub_rede_pub_a_id`, `sufixo`, `tabela_app_id` e `vpc_app_id`.
- **Saídas:** `tabela_do_regional`.
- **Provider:** recebe a configuração da raiz (`providers.tf`); o módulo não configura provider.