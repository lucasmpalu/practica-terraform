terraform {                           # ← OBLIGATORIO (palabra clave de Terraform)
  backend "s3" {                      # ← OBLIGATORIO "backend", "s3" es el TIPO que eliges
    bucket = "terraform-state-nginx-project"  # ← nombre lo podes inventar, pero debe ser único a nivel global
    key    = "dev/terraform.tfstate"          # ← path: lo inventas, se crea dentro del bucket
    region = "us-east-1"                      # ← la región donde se crea el bucket
  }
}