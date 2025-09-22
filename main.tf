# Modulos

module "nginx_server" {
  source = "./nginx_server_modules"
  ami_id        = var.ami_id       
  instance_type = var.instance_type
  server_name   = var.server_name
  environment   = var.environment

}



# En el root uso "module + nombre del modulo + output definido en el modulo"
# Dentro del modulo uso "recurso + nombre del recurso + atributo deseado"

output "nginx_dev_server_public_ip" {
  value       = module.nginx_server.nginx_server_public_ip
  description = "La dirección IP pública de la instancia EC2 que ejecuta Nginx"
}

output "nginx_dev_server_url" {
  value       = module.nginx_server.nginx_server_url
  description = "La URL para acceder al servidor Nginx"
}

output "nginx_dev_server_public_dns" {
  value       = module.nginx_server.nginx_server_public_dns
  description = "La DNS pública de la instancia EC2 que ejecuta Nginx"
}


