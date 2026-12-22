variable "project_name" {
  description = "Nombre corto del proyecto, usado en los nombres de Azure."
  type        = string
  default     = "infra-copilot-lab"
}

variable "environment" {
  description = "Entorno incluido en nombres y etiquetas."
  type        = string
  default     = "dev"
}

variable "location" {
  description = "Región Azure donde se crearán los recursos."
  type        = string
  default     = "eastus2"
}

variable "virtual_network_address_space" {
  description = "Espacio CIDR de la red virtual."
  type        = list(string)
  default     = ["10.20.0.0/16"]
}

variable "subnet_address_prefixes" {
  description = "Prefijos CIDR de la subred."
  type        = list(string)
  default     = ["10.20.1.0/24"]
}

variable "tags" {
  description = "Etiquetas adicionales aplicadas a los recursos que las admiten."
  type        = map(string)
  default     = {}
}
