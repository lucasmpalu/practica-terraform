# Dentro del modulo uso "recurso + nombre del recurso + atributo deseado"
# En el root uso "module + nombre del modulo + output definido en el modulo"

# Output para mostrar la IP pública de la instancia EC2
output "nginx_server_public_ip" {
  value       = aws_instance.nginx-server.public_ip
  description = "La dirección IP pública de la instancia EC2 que ejecuta Nginx"
}

# Output para mostrar la URL de acceso a Nginx
output "nginx_server_url" {
  value       = "http://${aws_instance.nginx-server.public_ip}"
  description = "La URL para acceder al servidor Nginx"
}

# Output para mostrar la DNS público de la instancia EC2
output "nginx_server_public_dns" {
  value       = aws_instance.nginx-server.public_dns 
  description = "La DNS pública de la instancia EC2 que ejecuta Nginx"
}

