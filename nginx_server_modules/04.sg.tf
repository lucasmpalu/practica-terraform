

resource "aws_security_group" "nginx-sg" {
  name        = "nginx-sg"
  description = "Allow HTTP and SSH traffic"
  vpc_id      = "vpc-06a8abb611ca3b396"

  ingress {
    from_port   = 80 
    to_port     = 80
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  ingress {
    from_port   = 22
    to_port     = 22
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  egress {
    from_port   = 0 # Permitir todo el tráfico saliente
    to_port     = 0 # Permitir todo el tráfico saliente
    protocol    = "-1" # Permitir todo el tráfico saliente
    cidr_blocks = ["0.0.0.0/0"] # Permitir todo el tráfico saliente
  }

      tags = {
        Name        = "nginx-server-sg"
        Environment = "Testing"
        Owner       = "lucasmpalu@gmail.com"
        Team        = "DevOps"
        Project     = "Terraform"
    }

}
