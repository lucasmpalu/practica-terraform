# Crear una instancia EC2 con Nginx instalado y configurado para iniciarse automáticamente
resource "aws_instance" "nginx-server" { 
  ami                         = var.ami_id
  instance_type               = var.instance_type
  subnet_id                   = "subnet-026ff86dae05f54bd" # Si no se especifica, se crea en la subnet por defecto y si no hay, falla
  associate_public_ip_address = true

  key_name = aws_key_pair.nginx-server-dev-ssh.key_name     # Propiedad del recurso aws_key_pair -> nginx-server-dev-ssh -> key_name

  vpc_security_group_ids = [aws_security_group.nginx-sg.id] # Viene del recurso aws_security_group -> nginx-sg -> id
  
   user_data = <<-EOF
    #!/bin/bash
    sudo yum update -y
    sudo yum install nginx -y
    sudo systemctl start nginx
    sudo systemctl enable nginx
    echo "<h1>Welcome to Nginx Server</h1>" | sudo tee /usr/share/nginx/html/index.html
    EOF
  tags = {
        Name        = var.server_name
        Environment = var.environment
        Owner       = "lucasmpalu@gmail.com"
        Team        = "DevOps"
        Project     = "Terraform"
    }
}