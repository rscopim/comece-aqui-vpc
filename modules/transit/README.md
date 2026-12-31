# Módulo transit

Módulo 11 do lab: a VPC temporária, o Transit Gateway, os dois anexos e as rotas de ida e volta.

- **Entradas:** `sub_rede_app_a_id`, `sufixo`, `tabela_app_id` e `vpc_app_id`.
- **Saídas:** `grupo_temp`, `sub_rede_temp_a` e `vpc_temp_id`.
- **Provider:** recebe a configuração da raiz (`providers.tf`); o módulo não configura provider.