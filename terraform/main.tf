# ============================================================
# EFT ADY1103 - Monitoreo y Observabilidad
# Sector 5: Contabilidad y Finanzas
# Infraestructura AWS mediante Terraform
# ============================================================

terraform {
  required_version = ">= 1.5.0"

  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.0"
    }
  }
}

# Configuracion del proveedor AWS.
provider "aws" {
  region = var.region
}

# ============================================================
# REDES EXISTENTES - AWS ACADEMY
# ============================================================

# VPC existente del entorno de laboratorio.
data "aws_vpc" "default" {
  id = "vpc-059b2d7779c9a0850"
}

# Subred publica destinada al servidor de observabilidad.
data "aws_subnet" "public" {
  id = "subnet-0da14854930293c9b"
}

# ============================================================
# IMAGEN DEL SISTEMA OPERATIVO
# ============================================================

# Seleccion de la imagen oficial Ubuntu Server 22.04 LTS.
data "aws_ami" "ubuntu" {
  most_recent = true
  owners      = ["099720109477"]

  filter {
    name   = "name"
    values = ["ubuntu/images/hvm-ssd/ubuntu-jammy-22.04-amd64-server-*"]
  }

  filter {
    name   = "architecture"
    values = ["x86_64"]
  }
}

# ============================================================
# SEGURIDAD DE RED
# ============================================================

resource "aws_security_group" "observability" {
  name        = "${var.project}-sg"
  description = "Security group for observability lab"
  vpc_id      = data.aws_vpc.default.id

  # Acceso SSH restringido a la IP del administrador.
  ingress {
    description = "SSH restricted to administrator"
    from_port   = 22
    to_port     = 22
    protocol    = "tcp"
    cidr_blocks = [var.admin_cidr]
  }

  # Acceso a Grafana restringido a la IP del administrador.
  ingress {
    description = "Grafana restricted to administrator"
    from_port   = 3000
    to_port     = 3000
    protocol    = "tcp"
    cidr_blocks = [var.admin_cidr]
  }

  # Permite conexiones salientes hacia servicios AWS,
  # repositorios de software e imagenes Docker.
  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }

  # Taxonomia FinOps del Security Group.
  tags = {
    Project     = var.project
    Environment = "Lab"
    ManagedBy   = "Terraform"
    Purpose     = "Observability"
    Department  = "Contabilidad"
    CostCenter  = "Sector5"
  }
}

# ============================================================
# INSTANCIA EC2 - SERVIDOR DE OBSERVABILIDAD
# ============================================================

resource "aws_instance" "observability" {

  # Sistema operativo y capacidad de procesamiento.
  ami           = data.aws_ami.ubuntu.id
  instance_type = "t2.small"

  # Configuracion de conectividad y seguridad.
  subnet_id                   = data.aws_subnet.public.id
  vpc_security_group_ids      = [aws_security_group.observability.id]
  key_name                    = "vockey"
  iam_instance_profile        = "LabInstanceProfile"
  associate_public_ip_address = true

  # Almacenamiento persistente EBS de 20 GB.
  # El cifrado protege los datos almacenados.
  root_block_device {
    volume_size           = 20
    volume_type           = "gp3"
    delete_on_termination = true
    encrypted             = true
  }

  # Taxonomia FinOps aplicada al almacenamiento EBS.
  volume_tags = {
    Project     = var.project
    Environment = "Lab"
    ManagedBy   = "Terraform"
    Purpose     = "Observability"
    Department  = "Contabilidad"
    CostCenter  = "Sector5"
  }

  # Configuracion segura del servicio de metadatos IMDSv2.
  # El limite de 2 saltos permite que los contenedores
  # Docker obtengan credenciales temporales del rol IAM
  # para publicar metricas en Amazon CloudWatch.
  metadata_options {
    http_endpoint               = "enabled"
    http_tokens                 = "required"
    http_put_response_hop_limit = 2
  }

  # Taxonomia FinOps aplicada a la instancia EC2.
  tags = {
    Name        = "${var.project}-server"
    Project     = var.project
    Environment = "Lab"
    ManagedBy   = "Terraform"
    Purpose     = "Observability"
    Department  = "Contabilidad"
    CostCenter  = "Sector5"
  }
}