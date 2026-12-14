### Provider requis par le module (sans configuration : fournie par l'appelant) ###
terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = ">= 6.0"
    }
  }
}

### Valeurs calculées ###
locals {
  name_prefix = "${var.project}-${var.env}"
}

### Image : Amazon Linux 2023 la plus récente ###
data "aws_ssm_parameter" "al2023" {
  name = var.ami_ssm_parameter
}

### Pare-feu : HTTP uniquement en entrée ###
resource "aws_security_group" "web" {
  name        = "${local.name_prefix}-sg-web"
  description = "HTTP uniquement depuis Internet, pas de SSH"
  vpc_id      = var.vpc_id

  ingress {
    description = "HTTP"
    from_port   = 80
    to_port     = 80
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  egress {
    description = "Tout le trafic sortant"
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }

  tags = {
    Name = "${local.name_prefix}-sg-web"
  }
}

### Serveur web Nginx ###
resource "aws_instance" "web" {
  ami                         = data.aws_ssm_parameter.al2023.value
  instance_type               = var.instance_type
  subnet_id                   = var.subnet_id
  vpc_security_group_ids      = [aws_security_group.web.id]
  associate_public_ip_address = true

  # IMDSv2 obligatoire (sécurité des métadonnées de l'instance)
  metadata_options {
    http_tokens = "required"
  }

  user_data = templatefile("${path.module}/templates/user_data.sh.tpl", {
    project = var.project
    env     = var.env
  })
  user_data_replace_on_change = true

  tags = {
    Name = "${local.name_prefix}-web"
  }
}