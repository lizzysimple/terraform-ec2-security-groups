provider "aws" {
    region = "us-east-1"

}

resource "aws_security_group" "frontend_sg" {
  name = "frontend-sg"

  ingress {
    from_port   = 80
    to_port     = 80
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  ingress {
    from_port   = 8080
    to_port     = 8080
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }
}

resource "aws_security_group" "backend_sg" {
  name = "backend-sg"

  ingress {
    from_port   = 5000
    to_port     = 5000
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }
}

resource "aws_security_group" "database_sg" {
  name = "database-sg"

  ingress {
    from_port   = 3306
    to_port     = 3306
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }
}

resource "aws_instance" "frontend" {
    ami = var.ubuntu_ami_id
    instance_type = var.instance_type
    vpc_security_group_ids = [aws_security_group.frontend_sg.id]
    tags = {Name: "frontend"}
  
}

resource "aws_instance" "backend" {
    ami = var.ubuntu_ami_id
    instance_type = var.instance_type
    vpc_security_group_ids = [aws_security_group.backend_sg.id]
    tags = {Name: "backend"}
  
}

resource "aws_instance" "database" {
    ami = var.aws_ami_id
    instance_type = var.instance_type
    vpc_security_group_ids = [aws_security_group.database_sg.id]
    tags = {Name: "database"}
  
}