# As entradas da raiz. Os módulos temporários acrescentam aqui a variável que os liga.

# As etiquetas de todo o lab: o providers.tf põe estas tags em todo recurso que aceita tags
variable "tags" {
  type        = map(string)
  description = "Etiquetas aplicadas a todos os recursos do lab."

  default = {
    Projeto = "comece-aqui-vpc"
    Caminho = "terraform" # o identificador de tudo o que foi criado pelo Terraform
  }
}

# Liga (true) ou desliga (false) o módulo 08: o Flow Log e o DNS privado. Com false, o apply apaga o que ele criou
variable "dns_logs" {
  type        = bool
  description = "Liga o módulo dns-logs (módulo 08 do lab)."
  default     = false
}

# Os IPs de agora dos ambientes do CloudShell (módulo 08, parte B). Ficam vazios (null) até lá
variable "ip_app" {
  type        = string
  description = "IP privado de agora do ambiente vpc-lab-cs-app."
  default     = null
}

variable "ip_dados" {
  type        = string
  description = "IP privado de agora do ambiente vpc-lab-cs-dados."
  default     = null
}

# Liga ou desliga o módulo 09: os NAT Gateways
variable "nat" {
  type        = bool
  description = "Liga o módulo nat (módulo 09 do lab)."
  default     = false
}

# Liga ou desliga o módulo 10: o endpoint de interface do STS
variable "privatelink" {
  type        = bool
  description = "Liga o módulo privatelink (módulo 10 do lab)."
  default     = false
}

# Liga ou desliga o módulo 11: o Transit Gateway e a VPC temporária
variable "transit" {
  type        = bool
  description = "Liga o módulo transit (módulo 11 do lab)."
  default     = false
}