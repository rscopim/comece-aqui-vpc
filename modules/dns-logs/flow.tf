# O grupo de logs que recebe o Flow Log: os registros se apagam sozinhos depois de 1 dia
resource "aws_cloudwatch_log_group" "flow_dados" {
  name              = "/vpc-lab/flow-dados${var.sufixo}"
  retention_in_days = 1
  # A classe completa (Padrão). A classe não muda depois de criada
  log_group_class = "STANDARD"
}

# Quem pode usar a função: só o serviço de Flow Logs (a "relação de confiança")
data "aws_iam_policy_document" "flow_confia" {
  statement {
    actions = ["sts:AssumeRole"]

    principals {
      type        = "Service"
      identifiers = ["vpc-flow-logs.amazonaws.com"]
    }
  }
}

# A função que o Flow Log usa para gravar no CloudWatch (no console: "Criar e usar um novo perfil de serviço")
resource "aws_iam_role" "flow" {
  name               = "vpc-lab-flow-role${var.sufixo}"
  assume_role_policy = data.aws_iam_policy_document.flow_confia.json
}

# O que a função pode fazer: as permissões que a documentação da AWS indica para Flow Logs
data "aws_iam_policy_document" "flow_grava" {
  statement {
    actions = [
      "logs:CreateLogGroup",
      "logs:CreateLogStream",
      "logs:PutLogEvents",
      "logs:DescribeLogGroups",
      "logs:DescribeLogStreams",
    ]
    resources = ["*"]
  }
}

resource "aws_iam_role_policy" "flow" {
  name   = "vpc-lab-flow-grava-logs${var.sufixo}"
  role   = aws_iam_role.flow.id
  policy = data.aws_iam_policy_document.flow_grava.json
}

# O Flow Log da VPC de dados: todo o tráfego (aceito e rejeitado), agregado a cada 1 minuto
resource "aws_flow_log" "dados" {
  vpc_id                   = var.vpc_dados_id
  traffic_type             = "ALL"
  max_aggregation_interval = 60
  log_destination_type     = "cloud-watch-logs"
  log_destination          = aws_cloudwatch_log_group.flow_dados.arn
  iam_role_arn             = aws_iam_role.flow.arn

  # Espera a permissão existir antes de ligar o Flow Log
  depends_on = [aws_iam_role_policy.flow]

  tags = {
    Name = "vpc-lab-flow-dados${var.sufixo}"
  }
}