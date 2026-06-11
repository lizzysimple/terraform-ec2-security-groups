provider "aws" {
    region = "us-east-1"

}

resource "aws_instance" "frontend" {
    ami = var.ubuntu_ami_id
    instance_type = var.instance_type
    tags = {Name: "frontend"}
  
}

resource "aws_instance" "backend" {
    ami = var.ubuntu_ami_id
    instance_type = var.instance_type
    tags = {Name: "backend"}
  
}

resource "aws_instance" "database" {
    ami = var.aws_ami_id
    instance_type = var.instance_type
    tags = {Name: "database"}
  
}