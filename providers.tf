# Como falar com a AWS. Só a raiz configura provider: cada módulo recebe a configuração dele no main.tf.
# A etiqueta Modulo diz de qual módulo o recurso veio. Cada módulo temporário acrescenta aqui a configuração dele.

# A configuração padrão: a do módulo base (módulos 02 a 06)
provider "aws" {
  region = local.regiao

  default_tags {
    tags = merge(var.tags, { Modulo = "base" })
  }
}

# Módulo 08: alias = um nome para esta configuração, que o main.tf passa ao módulo dns-logs
provider "aws" {
  alias  = "dns_logs"
  region = local.regiao

  default_tags {
    tags = merge(var.tags, { Modulo = "dns-logs" })
  }
}

# Módulo 09: alias = um nome para esta configuração, que o main.tf passa ao módulo nat
provider "aws" {
  alias  = "nat"
  region = local.regiao

  default_tags {
    tags = merge(var.tags, { Modulo = "nat" })
  }
}

# Módulo 10: alias = um nome para esta configuração, que o main.tf passa ao módulo privatelink
provider "aws" {
  alias  = "privatelink"
  region = local.regiao

  default_tags {
    tags = merge(var.tags, { Modulo = "privatelink" })
  }
}

# Módulo 11: alias = um nome para esta configuração, que o main.tf passa ao módulo transit
provider "aws" {
  alias  = "transit"
  region = local.regiao

  default_tags {
    tags = merge(var.tags, { Modulo = "transit" })
  }
}