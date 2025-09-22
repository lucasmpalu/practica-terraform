# GENERAR CLAVE SSH PUBLICA Y PRIVADA PARA ACCEDER A LA INSTANCIA
# LAS DOS SE GUARDAN Y LA PUBLICA LA SUBIMOS A AWS
# ssh-keygen -t rsa -b 2048 -f "nginx-server-ssh"

# Recurso para crear un par de llaves en AWS (una pública y una privada)
# La llave pública se sube a AWS y la privada se queda en local
resource "aws_key_pair" "nginx-server-dev-ssh" {
  key_name   = "${var.server_name}-ssh"
  public_key = file("./nginx-server-dev-ssh.key.pub") # Ruta al archivo de la llave pública
  tags = {
        Name        = "${var.server_name}-ssh"
        Environment = var.environment
        Owner       = "lucasmpalu@gmail.com"
        Team        = "DevOps"
        Project     = "Terraform"
        }
}