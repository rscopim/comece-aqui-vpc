# Módulo dns-logs

Módulo 08 do lab: o Flow Log da VPC de dados (grupo de logs com 1 dia de retenção e função do IAM) e a zona privada `lab.interno`, com os registros `app` e `dados`.

- **Entradas:** `sufixo`, `vpc_app_id`, `vpc_dados_id` e, na parte B, `ip_app` e `ip_dados`.
- **Saídas:** Nenhuma.
- **Provider:** recebe a configuração da raiz (`providers.tf`); o módulo não configura provider.