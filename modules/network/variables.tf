###################################
# modules/network/variables.tf
###################################

variable "vpc_cidr" {
  description = "CIDR block da VPC"
  default     = "10.42.0.0/16"
}

variable "public_subnet_cidr" {
  description = "CIDR block da subnet pública"
  default     = "10.42.1.0/24"
}

variable "availability_zone" {
  description = "Zona de disponibilidade"
  default     = "us-east-1a"
}

variable "my_ip_cidr" {
  description = "Seu IP para liberar SSH"
  default     = "0.0.0.0/0"
}

variable "env_name" {
  description = "Nome do ambiente (ex.: dev, prod)"
  default     = "dev"
}
