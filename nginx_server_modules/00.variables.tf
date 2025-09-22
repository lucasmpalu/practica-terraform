# Variables del modulo de servidor Nginx
# SOLO DEFINICIÓN de variables para el módulo de servidor Nginx
# Definen que parámetros se pueden pasar al módulo y sus valores por defecto

variable "ami_id" {
  description = "ID de la AMI para la instancia EC2"
  type        = string
}

variable "instance_type" {
  description = "Tipo de instancia EC2"
  type        = string
}

variable "server_name" {
  description = "Nombre del servidor"
  type        = string
}

variable "environment" {
  description = "Entorno de la instancia"
  type        = string
}
